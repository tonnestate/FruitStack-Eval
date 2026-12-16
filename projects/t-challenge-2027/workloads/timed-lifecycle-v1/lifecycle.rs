//! Synthetic infrastructure adapter only. No planner, authority or database.
//! rustc --edition=2021 --test lifecycle.rs -o lifecycle-test
use std::collections::{BTreeMap, BTreeSet, VecDeque};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum State { Sleeping, Starting, Ready, Draining, Failed }
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Action { Start, Drain, Sleep }
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Params {
    pub capacity_per_tick: u32,
    pub boot_ticks: u32,
    pub drain_ticks: u32,
    pub min_ready_ticks: u32,
    pub min_sleep_ticks: u32,
    // Synthetic per-state watts. Each tick is exactly one second.
    pub watts: [u32; 5],
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Request { pub id: u64, pub deadline: u64 }
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Totals {
    pub submitted: u128,
    pub served: u128,
    pub rejected: u128,
    pub expired: u128,
    pub lost: u128,
    pub joules: u128,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Observation {
    pub state: State,
    pub since: u64,
    pub assignable_per_tick: u32,
    pub queued: usize,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Error { BadParams, DuplicateResource, UnknownResource, WrongState,
    Dwell, OutstandingWork, DuplicateRequest, ClockOverflow }
struct Resource {
    params: Params, site: u32, state: State, since: u64,
    queue: VecDeque<Request>,
}
pub struct Simulator {
    now: u64, resources: BTreeMap<u32, Resource>,
    seen: BTreeSet<u64>, totals: Totals,
}
impl Default for Simulator {
    fn default() -> Self {
        Self { now:0, resources:BTreeMap::new(), seen:BTreeSet::new(),
            totals:Totals::default() }
    }
}
impl Simulator {
    pub fn now(&self) -> u64 { self.now }
    pub fn totals(&self) -> Totals { self.totals }
    pub fn queued(&self) -> u128 {
        self.resources.values().map(|r| r.queue.len() as u128).sum()
    }
    pub fn conserved(&self) -> bool {
        let t=self.totals;
        t.submitted==t.served+t.rejected+t.expired+t.lost+self.queued()
    }
    pub fn add(&mut self, id:u32, site:u32, p:Params, ready:bool) -> Result<(),Error> {
        if p.capacity_per_tick==0 || p.boot_ticks==0 || p.drain_ticks==0 {
            return Err(Error::BadParams);
        }
        if self.resources.contains_key(&id) { return Err(Error::DuplicateResource); }
        self.resources.insert(id, Resource {params:p,site,
            state:if ready {State::Ready} else {State::Sleeping},
            since:self.now,queue:VecDeque::new()});
        Ok(())
    }
    pub fn observe(&self,id:u32)->Result<Observation,Error> {
        let r=self.resources.get(&id).ok_or(Error::UnknownResource)?;
        Ok(Observation {state:r.state,since:r.since,
            assignable_per_tick:if r.state==State::Ready {r.params.capacity_per_tick} else {0},
            queued:r.queue.len()})
    }
    // Called only by the test harness after external authority admission.
    // Success means simulator state changed, not a production effect receipt.
    pub fn apply(&mut self,id:u32,action:Action)->Result<(),Error> {
        let r=self.resources.get_mut(&id).ok_or(Error::UnknownResource)?;
        let age=self.now-r.since;
        let next=match (r.state,action) {
            (State::Sleeping,Action::Start) => {
                if age<u64::from(r.params.min_sleep_ticks) {return Err(Error::Dwell)}
                State::Starting
            },
            (State::Ready,Action::Drain) => {
                if age<u64::from(r.params.min_ready_ticks) {return Err(Error::Dwell)}
                State::Draining
            },
            (State::Draining,Action::Sleep) => {
                if !r.queue.is_empty() {return Err(Error::OutstandingWork)}
                if age<u64::from(r.params.drain_ticks) {return Err(Error::Dwell)}
                State::Sleeping
            },
            _=>return Err(Error::WrongState),
        };
        r.state=next; r.since=self.now; Ok(())
    }
    // Duplicate request IDs are rejected as input errors, not counted twice.
    // A new submitted request that cannot be assigned counts as rejected.
    pub fn submit(&mut self,id:u32,job:Request)->Result<bool,Error> {
        if !self.seen.insert(job.id) {return Err(Error::DuplicateRequest)}
        self.totals.submitted+=1;
        if job.deadline<=self.now {
            self.totals.expired+=1; return Ok(false);
        }
        if let Some(r)=self.resources.get_mut(&id) {
            if r.state==State::Ready {
                r.queue.push_back(job); return Ok(true)
            }
        }
        self.totals.rejected+=1; Ok(false)
    }
    // Fault is an observed external event, not an authorized control action.
    pub fn fail_site(&mut self,site:u32) {
        for r in self.resources.values_mut().filter(|r|r.site==site) {
            self.totals.lost+=r.queue.len() as u128;
            r.queue.clear();
            if r.state!=State::Failed {r.state=State::Failed; r.since=self.now;}
        }
    }
    // Boundary order: consume state energy over [now,now+1), complete
    // service by now+1, expire unserved due work, confirm boot completion.
    pub fn tick(&mut self)->Result<(),Error> {
        let end=self.now.checked_add(1).ok_or(Error::ClockOverflow)?;
        for r in self.resources.values_mut() {
            let index=match r.state {State::Sleeping=>0,State::Starting=>1,
                State::Ready=>2,State::Draining=>3,State::Failed=>4};
            self.totals.joules+=u128::from(r.params.watts[index]);
            // Service quantum is one whole request, FIFO. No request may
            // finish after its inclusive completion deadline.
            let before=r.queue.len();
            r.queue.retain(|job|job.deadline>=end);
            self.totals.expired+=(before-r.queue.len()) as u128;
            if matches!(r.state,State::Ready|State::Draining) {
                for _ in 0..r.params.capacity_per_tick {
                    if r.queue.pop_front().is_none() {break}
                    self.totals.served+=1;
                }
            }
            let before=r.queue.len();
            r.queue.retain(|job|job.deadline>end);
            self.totals.expired+=(before-r.queue.len()) as u128;
            if r.state==State::Starting && end-r.since>=u64::from(r.params.boot_ticks) {
                r.state=State::Ready; r.since=end;
            }
        }
        self.now=end; Ok(())
    }
}
#[cfg(test)]
mod tests {
    use super::*;
    fn params()->Params {
        Params {capacity_per_tick:2,boot_ticks:2,drain_ticks:1,
            min_ready_ticks:1,min_sleep_ticks:0,watts:[10,80,100,90,0]}
    }
    fn job(id:u64,deadline:u64)->Request {Request{id,deadline}}
    #[test]
    fn boot_and_drain_energy_and_work() {
        let mut s=Simulator::default(); s.add(1,1,params(),false).unwrap();
        s.apply(1,Action::Start).unwrap();
        assert_eq!(s.observe(1).unwrap().assignable_per_tick,0);
        assert!(!s.submit(1,job(1,5)).unwrap());
        s.tick().unwrap();
        assert_eq!(s.observe(1).unwrap().state,State::Starting);
        s.tick().unwrap();
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
        assert_eq!(s.apply(1,Action::Drain),Err(Error::Dwell));
        s.tick().unwrap();
        for id in 2..=4 {assert!(s.submit(1,job(id,8)).unwrap());}
        s.apply(1,Action::Drain).unwrap();
        assert_eq!(s.observe(1).unwrap().assignable_per_tick,0);
        assert_eq!(s.apply(1,Action::Sleep),Err(Error::OutstandingWork));
        assert!(!s.submit(1,job(5,8)).unwrap());
        s.tick().unwrap(); assert_eq!(s.queued(),1);
        assert_eq!(s.apply(1,Action::Sleep),Err(Error::OutstandingWork));
        s.tick().unwrap(); s.apply(1,Action::Sleep).unwrap(); s.tick().unwrap();
        assert_eq!(s.totals(),Totals{submitted:5,served:3,rejected:2,
            expired:0,lost:0,joules:450});
        assert!(s.conserved());
    }
    #[test]
    fn site_fault_loses_pending_work_but_not_other_site() {
        let mut s=Simulator::default();
        for (id,site) in [(1,7),(2,7),(3,8)] {s.add(id,site,params(),true).unwrap();}
        for id in 1..=3 {assert!(s.submit(id,job(id.into(),3)).unwrap());}
        s.fail_site(7); s.fail_site(7);
        assert_eq!(s.observe(1).unwrap().state,State::Failed);
        assert_eq!(s.observe(3).unwrap().state,State::Ready);
        s.tick().unwrap();
        assert_eq!(s.totals(),Totals{submitted:3,served:1,rejected:0,
            expired:0,lost:2,joules:100});
        assert!(s.conserved());
    }
    #[test]
    fn deadline_and_duplicate_accounting() {
        let mut s=Simulator::default(); s.add(1,1,params(),true).unwrap();
        for id in 1..=3 {assert!(s.submit(1,job(id,1)).unwrap());}
        assert_eq!(s.submit(1,job(1,2)),Err(Error::DuplicateRequest));
        s.tick().unwrap();
        assert_eq!(s.totals(),Totals{submitted:3,served:2,rejected:0,
            expired:1,lost:0,joules:100});
        assert!(s.conserved());
    }
    #[test]
    fn sleeping_dwell_and_fault_during_boot() {
        let mut s=Simulator::default(); let mut p=params(); p.min_sleep_ticks=1;
        s.add(1,1,p,false).unwrap();
        assert_eq!(s.apply(1,Action::Start),Err(Error::Dwell));
        s.tick().unwrap(); s.apply(1,Action::Start).unwrap(); s.tick().unwrap();
        s.fail_site(1); s.tick().unwrap();
        assert_eq!(s.observe(1).unwrap().state,State::Failed);
        assert_eq!(s.observe(1).unwrap().assignable_per_tick,0);
        assert_eq!(s.totals().joules,90);
        assert!(s.conserved());
    }
}
