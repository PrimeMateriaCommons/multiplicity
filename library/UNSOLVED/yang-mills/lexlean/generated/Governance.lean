module
public import Init
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 1000000000
namespace YangMills.Governance

public inductive EpistemicStatus where
  | Fact
  | Assumption
  | Conjecture
  | Heuristic
  | NumericalObservation
  | Unverified

public inductive Boundary where
  | NoGaugeTheory
  | NoAxiomVerification
  | NoContinuumLimit
  | NoPrizeClaim
  | LabelledAssertions
  | UnitsWithProvenance
  | PrimesNotMassScale

@[expose] public def defaultStatus : EpistemicStatus := EpistemicStatus.Unverified

@[expose] public def isAssertable : (status : EpistemicStatus) -> Bool
  | EpistemicStatus.Fact => true
  | EpistemicStatus.Assumption => false
  | EpistemicStatus.Conjecture => false
  | EpistemicStatus.Heuristic => false
  | EpistemicStatus.NumericalObservation => false
  | EpistemicStatus.Unverified => false

@[expose] public def boundaryCount : Nat := 7

public theorem factIsAssertable : (isAssertable (EpistemicStatus.Fact) = true) := by
  rfl

public theorem unverifiedNotAssertable : (isAssertable (EpistemicStatus.Unverified) = false) := by
  rfl

public theorem boundaryInventory : (boundaryCount = 7) := by
  decide

end YangMills.Governance
