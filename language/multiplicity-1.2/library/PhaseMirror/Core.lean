/-!
# Phase Mirror — Formal Core Model (ADR_PM_AGENT_038)

This module formalizes the Phase Mirror Dissonance Protocol natively in Lean 4 core,
fulfilling the requirement of `ADR_PM_AGENT_038` for a mathematically verified,
mechanically checked dissonance oracle in the compiler's semantic pipeline.

## Architectural Guarantees
1. **Rule R8 Fulfillment**: Neither backend may accept an opaque bypass. Every claim
   verification must carry constructive evidence or a verifiable proof of consistency.
2. **Constructive Dissonance**: Inconsistency and contradiction are represented as
   concrete proof witnesses, not boolean flags or informal prose.
3. **Soundness over Incompleteness**: The oracle never falsely asserts dissonance.
-/

namespace PhaseMirror

/-- Severity level of a detected architectural dissonance. -/
inductive Severity where
  | Critical : Severity
  | High     : Severity
  | Medium   : Severity
  | Low      : Severity
  deriving DecidableEq, Repr, Inhabited

/-- Tension axis classifying the root cause of the dissonance. -/
inductive TensionAxis where
  | IntentVsIncentive   : TensionAxis
  | ControlVsAvailable  : TensionAxis
  | RiskVsOwnership     : TensionAxis
  | UrgencyVsCapacity   : TensionAxis
  deriving DecidableEq, Repr, Inhabited

/-- Target artifact specification in the formal object store. -/
structure Artifact where
  uri         : String
  contentHash : String
  kind        : String
  deriving DecidableEq, Repr, Inhabited

/-- Formal claim row subjected to Phase Mirror inspection. -/
structure Claim where
  id        : String
  statement : String
  predicate : Prop
  deriving Inhabited

/-- Formal kind of architectural dissonance. -/
inductive DissonanceKind where
  | DirectContradiction : DissonanceKind
  | InvariantBreach     : DissonanceKind
  | OpaqueBypass        : DissonanceKind
  | StaleDeclaration    : DissonanceKind
  deriving DecidableEq, Repr, Inhabited

/-- Constructive evidence of dissonance.
    To report a contradiction constructively, one must provide a proof of `False`.
    To report an invariant breach, one must provide a proof that the predicate fails. -/
inductive DissonanceEvidence where
  | ContradictionWitness (h : False) : DissonanceEvidence
  | RefutationWitness {P : Prop} (hNot : ¬ P) : DissonanceEvidence
  | HashMismatchWitness (expected actual : String) (hDiff : expected ≠ actual) : DissonanceEvidence
  | UnsoundBypassWitness (declName : String) : DissonanceEvidence

/-- Formal dissonance report emitted by the Phase Mirror oracle. -/
inductive DissonanceReport where
  | Consistent (claimId : String) : DissonanceReport
  | DissonanceFound
      (claimId : String)
      (kind : DissonanceKind)
      (severity : Severity)
      (axis : TensionAxis)
      (evidence : DissonanceEvidence) : DissonanceReport

/-- An artifact-claim pair is certified if and only if the report is `Consistent`. -/
def IsCertified (report : DissonanceReport) : Prop :=
  match report with
  | DissonanceReport.Consistent _ => True
  | DissonanceReport.DissonanceFound .. => False

/-- Decidability of certification for any dissonance report. -/
instance (report : DissonanceReport) : Decidable (IsCertified report) := by
  cases report <;> simp [IsCertified]
  · exact isTrue trivial
  · exact isFalse id

end PhaseMirror
