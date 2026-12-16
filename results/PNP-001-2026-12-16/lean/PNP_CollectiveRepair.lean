import Lean

namespace PNPCollectiveRepair

/-- Independent quotient coordinates can be prescribed jointly; forbidden
    quotient values are excluded in every block by one simultaneous lift. -/
theorem joint_quotient_witness {I K : Type} {X Y : I → Type}
    (value : (i : I) → K → X i) (encode : (i : I) → X i → Y i)
    (forbidden : (i : I) → X i → Prop)
    (target : (i : I) → Y i) (lift : ((i : I) → Y i) → K)
    (lift_spec : ∀ s i, encode i (value i (lift s)) = s i)
    (target_safe : ∀ i x, forbidden i x → encode i x ≠ target i) :
    ∀ i, ¬ forbidden i (value i (lift target)) := by
  intro i hf
  exact target_safe i _ hf (lift_spec target i)

#print axioms joint_quotient_witness
end PNPCollectiveRepair
