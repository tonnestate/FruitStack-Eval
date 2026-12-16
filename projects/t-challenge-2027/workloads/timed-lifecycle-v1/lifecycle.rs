//! Synthetic infrastructure adapter only. No planner, authority or database.
//! rustc --edition=2021 --test lifecycle.rs -o lifecycle-test
use std::collections::{BTreeMap, BTreeSet, VecDeque};
use std::sync::Arc;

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
/// Synthetic service-completion latency, in integer one-second ticks.
/// Only successfully completed requests enter these statistics. Other
/// outcomes remain visible separately in Totals and queued().
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct LatencyStats {
    pub completed: u128,
    pub total_ticks: u128,
    pub max_ticks: u64,
}
struct QueuedRequest { request: Request, submitted_at: u64 }
struct InTransit { target: u32, arrival: u64, job: QueuedRequest }
struct Link {
    capacity: u32, delay: u32, admitted: u32, up: bool,
    pending: VecDeque<InTransit>,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct LinkObservation {
    pub region: u32, pub site: u32, pub up: bool,
    pub remaining_this_tick: u32, pub delay_ticks: u32, pub in_transit: usize,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Observation {
    pub site: u32,
    pub state: State,
    pub since: u64,
    pub assignable_per_tick: u32,
    pub queued: usize,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Error { BadParams, DuplicateResource, UnknownResource, WrongState,
    Dwell, OutstandingWork, DuplicateRequest, ClockOverflow, DuplicateLink, UnknownLink }
struct Resource {
    params: Params, site: u32, state: State, since: u64,
    queue: VecDeque<QueuedRequest>,
}
pub struct Simulator {
    now: u64, resources: BTreeMap<u32, Resource>, links: BTreeMap<(u32,u32), Link>,
    seen: BTreeSet<u64>, totals: Totals, latency: LatencyStats,
    // In-process identity, not a persistent version or security credential.
    generation: Arc<()>,
}
impl Default for Simulator {
    fn default() -> Self {
        Self { now:0, resources:BTreeMap::new(), links:BTreeMap::new(), seen:BTreeSet::new(),
            totals:Totals::default(), latency:LatencyStats::default(), generation:Arc::new(()) }
    }
}
impl Simulator {
    fn changed(&mut self) { self.generation=Arc::new(()); }
    pub fn now(&self) -> u64 { self.now }
    pub fn totals(&self) -> Totals { self.totals }
    pub fn latency(&self) -> LatencyStats { self.latency }
    // One coherent, deterministic in-memory observation at the current tick.
    // This is not a database snapshot or authorization token.
    pub fn observations(&self) -> Vec<(u32, Observation)> {
        self.resources.iter().map(|(&id,r)| (id,Self::observation(r))).collect()
    }
    fn observation(r:&Resource) -> Observation {
        Observation {site:r.site,state:r.state,since:r.since,
            assignable_per_tick:if r.state==State::Ready {r.params.capacity_per_tick} else {0},
            queued:r.queue.len()}
    }
    pub fn queued(&self) -> u128 {
        self.resources.values().map(|r| r.queue.len() as u128).sum()
    }
    pub fn conserved(&self) -> bool {
        let t=self.totals;
        t.submitted==t.served+t.rejected+t.expired+t.lost+self.queued()+self.in_transit()
            && self.latency.completed==t.served
    }
    pub fn in_transit(&self)->u128 {
        self.links.values().map(|l|l.pending.len() as u128).sum()
    }
    // A configured directed ingress link is the synthetic eligibility rule.
    // Its capacity is shared by every target resource at this site.
    pub fn add_link(&mut self,region:u32,site:u32,capacity:u32,delay:u32)->Result<(),Error> {
        if capacity==0 || delay==0 {return Err(Error::BadParams)}
        if self.links.contains_key(&(region,site)) {return Err(Error::DuplicateLink)}
        self.links.insert((region,site),Link{capacity,delay,admitted:0,up:true,
            pending:VecDeque::new()});
        self.changed(); Ok(())
    }
    pub fn link_observations(&self)->Vec<LinkObservation> {
        self.links.iter().map(|(&(region,site),l)|LinkObservation{
            region,site,up:l.up,remaining_this_tick:if l.up {l.capacity-l.admitted} else {0},
            delay_ticks:l.delay,in_transit:l.pending.len()}).collect()
    }
    // An observed link outage loses pending transmissions. Recovery does
    // not reset the admission budget within the current tick.
    pub fn set_link_up(&mut self,region:u32,site:u32,up:bool)->Result<(),Error> {
        let l=self.links.get_mut(&(region,site)).ok_or(Error::UnknownLink)?;
        if !up {self.totals.lost+=l.pending.len() as u128; l.pending.clear();}
        l.up=up; self.changed(); Ok(())
    }
    pub fn add(&mut self, id:u32, site:u32, p:Params, ready:bool) -> Result<(),Error> {
        if p.capacity_per_tick==0 || p.boot_ticks==0 || p.drain_ticks==0 {
            return Err(Error::BadParams);
        }
        if self.resources.contains_key(&id) { return Err(Error::DuplicateResource); }
        self.resources.insert(id, Resource {params:p,site,
            state:if ready {State::Ready} else {State::Sleeping},
            since:self.now,queue:VecDeque::new()});
        self.changed(); Ok(())
    }
    pub fn observe(&self,id:u32)->Result<Observation,Error> {
        let r=self.resources.get(&id).ok_or(Error::UnknownResource)?;
        Ok(Self::observation(r))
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
                if !r.queue.is_empty() || self.links.values().any(|l|l.pending.iter().any(|p|p.target==id)) {return Err(Error::OutstandingWork)}
                if age<u64::from(r.params.drain_ticks) {return Err(Error::Dwell)}
                State::Sleeping
            },
            _=>return Err(Error::WrongState),
        };
        r.state=next; r.since=self.now; self.changed(); Ok(())
    }
    // Duplicate request IDs are rejected as input errors, not counted twice.
    // A new submitted request that cannot be assigned counts as rejected.
    fn register(&mut self,job:Request)->Result<bool,Error> {
        if !self.seen.insert(job.id) {return Err(Error::DuplicateRequest)}
        self.changed();
        self.totals.submitted+=1;
        if job.deadline<=self.now {
            self.totals.expired+=1; return Ok(false);
        }
        Ok(true)
    }
    // Direct local fixture injection, not a routed network request.
    pub fn submit(&mut self,id:u32,job:Request)->Result<bool,Error> {
        if !self.register(job)? {return Ok(false)}
        if let Some(r)=self.resources.get_mut(&id) {
            if r.state==State::Ready {
                r.queue.push_back(QueuedRequest {request:job,submitted_at:self.now}); return Ok(true)
            }
        }
        self.totals.rejected+=1; Ok(false)
    }
    // Target selection is supplied by the caller. No routing optimizer.
    pub fn submit_regional(&mut self,region:u32,id:u32,job:Request)->Result<bool,Error> {
        if !self.register(job)? {return Ok(false)}
        if let Some(r)=self.resources.get(&id) {
            if r.state==State::Ready {
                if let Some(l)=self.links.get_mut(&(region,r.site)) {
                    if l.up && l.admitted<l.capacity {
                        if let Some(arrival)=self.now.checked_add(u64::from(l.delay)) {
                            // Even an arrival exactly at the deadline cannot
                            // complete the additional one-tick service.
                            if arrival<job.deadline {
                                l.admitted+=1;
                                l.pending.push_back(InTransit{target:id,arrival,
                                    job:QueuedRequest{request:job,submitted_at:self.now}});
                                return Ok(true)
                            }
                        }
                    }
                }
            }
        }
        self.totals.rejected+=1; Ok(false)
    }
    // Fault is an observed external event, not an authorized control action.
    pub fn fail_site(&mut self,site:u32) {
        self.changed();
        for (&(_,target_site),l) in self.links.iter_mut() {
            if target_site==site {self.totals.lost+=l.pending.len() as u128; l.pending.clear();}
        }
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
            r.queue.retain(|job|job.request.deadline>=end);
            self.totals.expired+=(before-r.queue.len()) as u128;
            if matches!(r.state,State::Ready|State::Draining) {
                for _ in 0..r.params.capacity_per_tick {
                    let Some(job)=r.queue.pop_front() else {break};
                    self.totals.served+=1;
                    let latency=end-job.submitted_at;
                    self.latency.completed+=1;
                    self.latency.total_ticks+=u128::from(latency);
                    self.latency.max_ticks=self.latency.max_ticks.max(latency);
                }
            }
            let before=r.queue.len();
            r.queue.retain(|job|job.request.deadline>end);
            self.totals.expired+=(before-r.queue.len()) as u128;
            if r.state==State::Starting && end-r.since>=u64::from(r.params.boot_ticks) {
                r.state=State::Ready; r.since=end;
            }
        }
        // Arrivals become serviceable only in the next interval. Work
        // admitted before drain may complete, but sleep is fenced while
        // an ingress transmission is outstanding.
        for l in self.links.values_mut() {
            l.admitted=0;
            let before=l.pending.len();
            l.pending.retain(|p|p.job.request.deadline>end);
            self.totals.expired+=(before-l.pending.len()) as u128;
            while l.pending.front().map_or(false, |p|p.arrival<=end) {
                let p=l.pending.pop_front().expect("front checked");
                match self.resources.get_mut(&p.target) {
                    Some(r) if matches!(r.state,State::Ready|State::Draining) => {
                        r.queue.push_back(p.job);
                    }
                    _=>self.totals.lost+=1,
                }
            }
        }
        self.now=end; self.changed(); Ok(())
    }
}
pub mod batch_check;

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
    fn observed_queue_latency_and_coherent_resource_view() {
        let mut s=Simulator::default();
        s.add(9,8,params(),true).unwrap();
        s.add(1,7,params(),true).unwrap();
        for id in 1..=3 {assert!(s.submit(1,job(id,4)).unwrap());}
        s.tick().unwrap();
        let view=s.observations();
        assert_eq!(view.len(),2);
        assert_eq!((view[0].0,view[0].1.site,view[0].1.queued),(1,7,1));
        assert_eq!((view[1].0,view[1].1.site,view[1].1.queued),(9,8,0));
        assert!(s.submit(1,job(4,4)).unwrap());
        s.tick().unwrap();
        assert_eq!(s.latency(),LatencyStats{completed:4,total_ticks:5,max_ticks:2});
        assert_eq!(s.totals().joules,400);
        assert!(s.conserved());
    }
    #[test]
    fn latency_does_not_hide_unserved_work() {
        let mut s=Simulator::default();
        s.add(1,7,params(),true).unwrap();
        for id in 1..=3 {s.submit(1,job(id,1)).unwrap();}
        s.tick().unwrap();
        assert_eq!(s.latency(),LatencyStats{completed:2,total_ticks:2,max_ticks:1});
        assert_eq!(s.totals().expired,1);
        assert!(s.submit(1,job(4,4)).unwrap());
        s.fail_site(7);
        assert_eq!(s.totals().lost,1);
        assert_eq!(s.latency().completed,2);
        assert!(s.conserved());
    }
    #[test]
    fn regional_eligibility_shared_capacity_and_latency() {
        let mut s=Simulator::default();
        s.add(1,7,params(),true).unwrap(); s.add(2,7,params(),true).unwrap();
        s.add_link(10,7,2,2).unwrap();
        assert!(s.submit_regional(10,1,job(1,5)).unwrap());
        assert!(s.submit_regional(10,2,job(2,5)).unwrap());
        assert!(!s.submit_regional(10,2,job(3,5)).unwrap());
        assert!(!s.submit_regional(11,1,job(4,5)).unwrap());
        assert_eq!(s.in_transit(),2); assert!(s.conserved());
        assert_eq!(s.link_observations()[0].remaining_this_tick,0);
        s.tick().unwrap();
        assert_eq!(s.link_observations()[0].remaining_this_tick,2);
        s.tick().unwrap(); assert_eq!(s.queued(),2);
        assert_eq!(s.totals().served,0);
        s.tick().unwrap();
        assert_eq!(s.latency(),LatencyStats{completed:2,total_ticks:6,max_ticks:3});
        assert_eq!(s.totals(),Totals{submitted:4,served:2,rejected:2,
            expired:0,lost:0,joules:600});
        assert!(s.conserved());
    }
    #[test]
    fn draining_fences_sleep_until_admitted_transit_completes() {
        let mut s=Simulator::default();
        s.add(1,7,params(),true).unwrap(); s.add_link(10,7,2,2).unwrap();
        s.tick().unwrap();
        assert!(s.submit_regional(10,1,job(1,7)).unwrap());
        s.apply(1,Action::Drain).unwrap(); s.tick().unwrap();
        assert_eq!(s.apply(1,Action::Sleep),Err(Error::OutstandingWork));
        assert!(!s.submit_regional(10,1,job(2,7)).unwrap());
        s.tick().unwrap(); assert_eq!(s.queued(),1);
        assert_eq!(s.apply(1,Action::Sleep),Err(Error::OutstandingWork));
        s.tick().unwrap(); s.apply(1,Action::Sleep).unwrap();
        assert_eq!(s.latency().max_ticks,3); assert!(s.conserved());
    }
    #[test]
    fn link_and_site_faults_count_transit_once() {
        let mut s=Simulator::default();
        s.add(1,7,params(),true).unwrap(); s.add_link(10,7,2,2).unwrap();
        assert!(s.submit_regional(10,1,job(1,5)).unwrap());
        s.set_link_up(10,7,false).unwrap(); s.set_link_up(10,7,true).unwrap();
        assert!(s.submit_regional(10,1,job(2,5)).unwrap());
        assert!(!s.submit_regional(10,1,job(3,5)).unwrap());
        s.fail_site(7); s.fail_site(7);
        s.tick().unwrap();
        assert_eq!(s.totals(),Totals{submitted:3,served:0,rejected:1,
            expired:0,lost:2,joules:0});
        assert_eq!(s.in_transit(),0); assert!(s.conserved());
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
