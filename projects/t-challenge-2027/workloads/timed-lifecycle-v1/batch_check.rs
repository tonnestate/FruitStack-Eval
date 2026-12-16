//! Independent, deliberately conservative witness checker for a single
//! simultaneous ingress batch after a proposed READY -> DRAINING action.
//! Not an optimizer, live authorization gate, or general timed SLA proof.
use super::{Request, Simulator, State};
use std::collections::{BTreeMap, BTreeSet, VecDeque};

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Fault { Normal, Site(u32), Link(u32,u32) }
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Demand {
    pub region: u32,
    pub requests: u32,
    pub max_ticks: u64,
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Allocation {
    pub region: u32,
    pub resource: u32,
    pub requests: u32,
}
#[derive(Clone, Debug)]
pub struct Witness { pub fault: Fault, pub allocations: Vec<Allocation> }
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Verdict {
    VerifiedBatch,
    UnknownPendingWork,
    UnknownClock,
    InvalidTarget,
    MinimumDwell,
    InvalidDemand,
    MissingOrDuplicateFault,
    UnknownRegion,
    InvalidAllocation,
    ResourceUnavailable,
    LinkUnavailable,
    LatencyExceeded,
    ResourceCapacityExceeded,
    LinkCapacityExceeded,
    DemandMismatch,
}

/// Opaque one-use local verification result. It cannot be constructed by a
/// caller or reused on another simulator. Not a real effect authorization.
#[derive(Debug)]
pub struct VerifiedDrain {
    generation: std::sync::Arc<()>,
    target: u32,
    policy_version: u64,
    demand: Vec<Demand>,
    normal: Vec<Allocation>,
}
/// Actual input, supplied by the replay harness. Its deadline is absolute.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BatchRequest { pub region: u32, pub request: Request }

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CommitError {
    StaleObservation,
    PolicyChanged,
    Transition(super::Error),
    BatchMismatch,
    DuplicateRequest,
    // Unexpected internal failure after the drain: state may have changed.
    AdmissionInvariant,
}

impl Simulator {
    /// The harness supplies demand, witnesses and the trusted policy revision
    /// from the same observation. No allocation is generated here.
    pub fn prepare_drain(&self, target:u32, policy_version:u64, demand:&[Demand],
        witnesses:&[Witness]) -> Result<VerifiedDrain,Verdict> {
        let verdict=self.verify_drain_batch(target,demand,witnesses);
        if verdict!=Verdict::VerifiedBatch {return Err(verdict)}
        // The verifier requires exactly one normal witness.
        let normal=witnesses.iter().find(|w|w.fault==Fault::Normal)
            .ok_or(Verdict::MissingOrDuplicateFault)?;
        Ok(VerifiedDrain {generation:self.generation.clone(),target,policy_version,
            demand:demand.to_vec(),normal:normal.allocations.clone()})
    }

    /// Check freshness and perform the simulated transition under one
    /// exclusive borrow. The trusted harness owns policy version updates.
    /// This does not grant authorization or dispatch a real external effect.
    /// The certificate covers only the batch and assumptions of the checker.
    pub fn commit_drain(&mut self, verified:VerifiedDrain,
        current_policy_version:u64) -> Result<(),CommitError> {
        self.check_drain_freshness(&verified,current_policy_version)?;
        self.apply(verified.target,super::Action::Drain).map_err(CommitError::Transition)
    }

    fn check_drain_freshness(&self, verified:&VerifiedDrain,
        current_policy_version:u64) -> Result<(),CommitError> {
        if current_policy_version!=verified.policy_version {
            return Err(CommitError::PolicyChanged);
        }
        if !std::sync::Arc::ptr_eq(&self.generation,&verified.generation) {
            return Err(CommitError::StaleObservation);
        }
        Ok(())
    }

    /// Execute precisely the normal-operation allocation previously verified.
    /// Preflight the complete actual request batch before changing state.
    /// No new optimizer: requests are consumed in caller order per region,
    /// using the supplied allocation order. No later arrivals or faults
    /// are certified. External authorization is outside this test adapter.
    pub fn commit_drain_batch(&mut self, verified:VerifiedDrain,
        current_policy_version:u64, requests:&[BatchRequest]) -> Result<(),CommitError> {
        self.check_drain_freshness(&verified,current_policy_version)?;
        let required:BTreeMap<_,_>=verified.demand.iter().map(|d|
            (d.region,(u128::from(d.requests),d.max_ticks))).collect();
        let mut ids=BTreeSet::new();
        let mut batches=BTreeMap::<u32,VecDeque<Request>>::new();
        for r in requests {
            let Some(&(_,max_ticks))=required.get(&r.region) else {
                return Err(CommitError::BatchMismatch);
            };
            // Use the exact deadline covered by the prepared demand contract.
            if self.now.checked_add(max_ticks)!=Some(r.request.deadline) {
                return Err(CommitError::BatchMismatch);
            }
            if self.seen.contains(&r.request.id) || !ids.insert(r.request.id) {
                return Err(CommitError::DuplicateRequest);
            }
            batches.entry(r.region).or_default().push_back(r.request);
        }
        if required.iter().any(|(region,(n,_))|
            batches.get(region).map_or(0,|q|q.len() as u128)!=*n) {
            return Err(CommitError::BatchMismatch);
        }
        let mut dispatch=Vec::with_capacity(requests.len());
        for a in &verified.normal {
            let q=batches.get_mut(&a.region).ok_or(CommitError::BatchMismatch)?;
            for _ in 0..a.requests {
                let job=q.pop_front().ok_or(CommitError::BatchMismatch)?;
                dispatch.push((a.region,a.resource,job));
            }
        }
        if batches.values().any(|q|!q.is_empty()) {
            return Err(CommitError::BatchMismatch);
        }

        // All ordinary validation failures above leave simulator state intact.
        // Given unchanged state, the verified capacity/eligibility and exact
        // request preflight imply success of each existing ingress operation.
        // An internal contradiction is reported, not silently counted as a
        // successful dispatch; no rollback is promised for such a failure.
        self.commit_drain(verified,current_policy_version)?;
        for (region,resource,job) in dispatch {
            if self.submit_regional(region,resource,job)!=Ok(true) {
                return Err(CommitError::AdmissionInvariant);
            }
        }
        Ok(())
    }

    /// All configured sites and ingress links are protected individually;
    /// each contingency occurs before admission of this batch. The proposed
    /// drain contributes no capacity. Fault witnesses may differ, assuming
    /// the fault is known before assignment. No simultaneous failures,
    /// future batches, return-path latency or service recovery are certified.
    /// This checks the current immutable borrow only, not a future effect.
    pub fn verify_drain_batch(&self, target:u32, demand:&[Demand],
        witnesses:&[Witness]) -> Verdict {
        let Some(draining)=self.resources.get(&target) else {
            return Verdict::InvalidTarget;
        };
        if draining.state!=State::Ready {return Verdict::InvalidTarget}
        if self.now-draining.since<u64::from(draining.params.min_ready_ticks) {
            return Verdict::MinimumDwell;
        }
        // Without a timed schedule of existing work, the single-batch
        // capacity argument must not be used to approve resource removal.
        if self.queued()!=0 || self.in_transit()!=0 {
            return Verdict::UnknownPendingWork;
        }
        let mut required=BTreeMap::new();
        for d in demand {
            if d.requests==0 || d.max_ticks==0 ||
                required.insert(d.region,(u128::from(d.requests),d.max_ticks)).is_some() {
                return Verdict::InvalidDemand;
            }
            if self.now.checked_add(d.max_ticks).is_none() {
                return Verdict::UnknownClock;
            }
        }
        if required.is_empty() {return Verdict::InvalidDemand}
        let mut faults=BTreeSet::from([Fault::Normal]);
        faults.extend(self.resources.values().map(|r|Fault::Site(r.site)));
        faults.extend(self.links.keys().map(|&(region,site)|Fault::Link(region,site)));
        let mut seen=BTreeSet::new();
        for w in witnesses {
            if !faults.contains(&w.fault) || !seen.insert(w.fault) {
                return Verdict::MissingOrDuplicateFault;
            }
            let mut by_region=BTreeMap::<u32,u128>::new();
            let mut by_resource=BTreeMap::<u32,u128>::new();
            let mut by_link=BTreeMap::<(u32,u32),u128>::new();
            for a in &w.allocations {
                if a.requests==0 {return Verdict::InvalidAllocation}
                let Some(&(_,max_ticks))=required.get(&a.region) else {
                    return Verdict::UnknownRegion;
                };
                let Some(r)=self.resources.get(&a.resource) else {
                    return Verdict::ResourceUnavailable;
                };
                if a.resource==target || r.state!=State::Ready ||
                    w.fault==Fault::Site(r.site) {
                    return Verdict::ResourceUnavailable;
                }
                let key=(a.region,r.site);
                let Some(link)=self.links.get(&key) else {
                    return Verdict::LinkUnavailable;
                };
                if !link.up || w.fault==Fault::Link(key.0,key.1) {
                    return Verdict::LinkUnavailable;
                }
                if u64::from(link.delay)+1>max_ticks {
                    return Verdict::LatencyExceeded;
                }
                let n=u128::from(a.requests);
                let resource_sum=by_resource.entry(a.resource).or_default();
                *resource_sum+=n;
                // Bound the entire batch by one service tick of capacity
                // even if its arrivals differ. With empty queues and no
                // later work this is sufficient, deliberately not necessary.
                if *resource_sum>u128::from(r.params.capacity_per_tick) {
                    return Verdict::ResourceCapacityExceeded;
                }
                let link_sum=by_link.entry(key).or_default();
                *link_sum+=n;
                if *link_sum>u128::from(link.capacity-link.admitted) {
                    return Verdict::LinkCapacityExceeded;
                }
                *by_region.entry(a.region).or_default()+=n;
            }
            if required.iter().any(|(region,(n,_))|
                by_region.get(region).copied().unwrap_or(0)!=*n) {
                return Verdict::DemandMismatch;
            }
        }
        if seen!=faults {return Verdict::MissingOrDuplicateFault}
        Verdict::VerifiedBatch
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::Params;
    fn fixture()->(Simulator,Vec<Demand>,Vec<Witness>) {
        let mut s=Simulator::default();
        let p=Params{capacity_per_tick:2,boot_ticks:2,drain_ticks:1,
            min_ready_ticks:1,min_sleep_ticks:0,watts:[10,80,100,90,0]};
        for id in 1..=3 {
            s.add(id,id,p,true).unwrap();
            s.add_link(10,id,2,2).unwrap();
        }
        s.tick().unwrap();
        let demand=vec![Demand{region:10,requests:2,max_ticks:3}];
        let mut witnesses=Vec::new();
        for fault in [Fault::Normal,Fault::Site(1),Fault::Site(2),
            Fault::Site(3),Fault::Link(10,1),Fault::Link(10,2),Fault::Link(10,3)] {
            let resource=if matches!(fault,Fault::Site(2)|Fault::Link(10,2)){3}else{2};
            witnesses.push(Witness{fault,allocations:vec![Allocation{
                region:10,resource,requests:2}]});
        }
        (s,demand,witnesses)
    }
    fn requests()->[BatchRequest;2] {
        [BatchRequest{region:10,request:Request{id:1,deadline:4}},
         BatchRequest{region:10,request:Request{id:2,deadline:4}}]
    }
    #[test]
    fn valid_witnesses_match_simulated_normal_batch() {
        let (mut s,d,w)=fixture();
        let verified=s.prepare_drain(1,1,&d,&w).unwrap();
        s.commit_drain_batch(verified,1,&requests()).unwrap();
        for _ in 0..3{s.tick().unwrap();}
        assert_eq!(s.totals().served,2);
        assert_eq!(s.latency().max_ticks,3);
        assert!(s.conserved());
    }
    #[test]
    fn fault_coverage_and_unavailable_capacity_are_checked() {
        let (s,d,mut w)=fixture();
        w.pop();
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::MissingOrDuplicateFault);
        let (_,_,mut w)=fixture();
        w[2].allocations[0].resource=2;
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::ResourceUnavailable);
        let (_,_,mut w)=fixture();
        w[5].allocations[0].resource=2;
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::LinkUnavailable);
    }
    #[test]
    fn duplicate_fault_and_excess_or_missing_work_are_rejected() {
        let (s,d,mut w)=fixture();
        w.push(w[0].clone());
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::MissingOrDuplicateFault);
        w.pop();
        w[0].allocations[0].requests=3;
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::ResourceCapacityExceeded);
        w[0].allocations[0].requests=1;
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::DemandMismatch);
    }
    #[test]
    fn latency_and_pending_work_fail_closed() {
        let (mut s,mut d,w)=fixture();
        d[0].max_ticks=2;
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::LatencyExceeded);
        d[0].max_ticks=3;
        assert!(s.submit_regional(10,2,Request{id:1,deadline:4}).unwrap());
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::UnknownPendingWork);
    }
    #[test]
    fn state_change_invalidates_prepared_drain_even_within_tick() {
        let (mut s,d,w)=fixture();
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        s.set_link_up(10,3,false).unwrap();
        s.set_link_up(10,3,true).unwrap();
        assert_eq!(s.commit_drain(token,7),Err(CommitError::StaleObservation));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
    }
    #[test]
    fn tick_and_submission_invalidate_prepared_drain() {
        let (mut s,d,w)=fixture();
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        s.tick().unwrap();
        assert_eq!(s.commit_drain(token,7),Err(CommitError::StaleObservation));
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        assert!(s.submit_regional(10,2,Request{id:1,deadline:5}).unwrap());
        assert_eq!(s.commit_drain(token,7),Err(CommitError::StaleObservation));
    }
    #[test]
    fn wrong_policy_and_cross_instance_token_fail() {
        let (mut s,d,w)=fixture();
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        assert_eq!(s.commit_drain(token,8),Err(CommitError::PolicyChanged));
        let (other,od,ow)=fixture();
        let token=other.prepare_drain(1,7,&od,&ow).unwrap();
        assert_eq!(s.commit_drain(token,7),Err(CommitError::StaleObservation));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
    }
    #[test]
    fn successful_commit_invalidates_other_prepared_results() {
        let (mut s,d,w)=fixture();
        let a=s.prepare_drain(1,7,&d,&w).unwrap();
        let b=s.prepare_drain(1,7,&d,&w).unwrap();
        s.commit_drain(a,7).unwrap();
        assert_eq!(s.commit_drain(b,7),Err(CommitError::StaleObservation));
        assert_eq!(s.observe(1).unwrap().state,State::Draining);
    }
    #[test]
    fn rejected_witness_cannot_prepare_transition() {
        let (mut s,d,mut w)=fixture();
        w.pop();
        assert!(matches!(s.prepare_drain(1,7,&d,&w),
            Err(Verdict::MissingOrDuplicateFault)));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
        s.fail_site(3);
        assert!(s.prepare_drain(1,7,&d,&w).is_err());
    }
    #[test]
    fn actual_dispatch_follows_bound_normal_witness() {
        let (mut s,d,mut w)=fixture();
        w[0].allocations[0].resource=3;
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        s.commit_drain_batch(token,7,&requests()).unwrap();
        assert_eq!(s.links.get(&(10,2)).unwrap().pending.len(),0);
        assert_eq!(s.links.get(&(10,3)).unwrap().pending.len(),2);
        for _ in 0..3{s.tick().unwrap();}
        assert_eq!(s.totals().served,2);
        assert_eq!(s.latency().total_ticks,6);
        assert!(s.conserved());
    }
    #[test]
    fn mismatched_batch_cannot_change_resources_or_admit_work() {
        let (mut s,d,w)=fixture();
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        assert_eq!(s.commit_drain_batch(token,7,&requests()[..1]),
            Err(CommitError::BatchMismatch));
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        let mut input=requests(); input[0].request.deadline=3;
        assert_eq!(s.commit_drain_batch(token,7,&input),Err(CommitError::BatchMismatch));
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        input=requests(); input[0].region=11;
        assert_eq!(s.commit_drain_batch(token,7,&input),Err(CommitError::BatchMismatch));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
        assert_eq!(s.totals().submitted,0);
        assert_eq!(s.in_transit(),0);
    }
    #[test]
    fn duplicate_actual_request_rejected_before_any_transition() {
        let (mut s,d,w)=fixture();
        let mut input=requests(); input[1].request.id=input[0].request.id;
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        assert_eq!(s.commit_drain_batch(token,7,&input),Err(CommitError::DuplicateRequest));
        // Register an already-expired request; it must not be replayed as new.
        assert!(!s.submit(2,Request{id:1,deadline:1}).unwrap());
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        assert_eq!(s.commit_drain_batch(token,7,&requests()),Err(CommitError::DuplicateRequest));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
        assert_eq!(s.totals().submitted,1);
        assert_eq!(s.in_transit(),0);
        assert!(s.conserved());
    }
    #[test]
    fn stale_batch_does_not_dispatch() {
        let (mut s,d,w)=fixture();
        let token=s.prepare_drain(1,7,&d,&w).unwrap();
        s.fail_site(3);
        assert_eq!(s.commit_drain_batch(token,7,&requests()),Err(CommitError::StaleObservation));
        assert_eq!(s.observe(1).unwrap().state,State::Ready);
        assert_eq!(s.totals().submitted,0);
    }
    #[test]
    fn shared_link_budget_applies_across_resources() {
        let (mut s,mut d,mut w)=fixture();
        let p=s.resources.get(&2).unwrap().params;
        s.add(4,2,p,true).unwrap();
        d[0].requests=3;
        w[0].allocations.push(Allocation{region:10,resource:4,requests:1});
        assert_eq!(s.verify_drain_batch(1,&d,&w),Verdict::LinkCapacityExceeded);
    }
}
