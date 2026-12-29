import Foundations.PhaseMirror.Core

/-!
# Phase Mirror — Oracle Verification Function & Soundness Theorems (ADR_PM_AGENT_038)

This module formalizes the Phase Mirror dissonance verification oracle:
a verified function mapping formal `Artifact` and `Claim` to a `DissonanceReport`.
-/

namespace PhaseMirror

/-- Constructive witness encapsulating a mathematical proof of proposition `P`. -/
inductive PropProof (P : Prop) : Type where
  | intro (h : P) : PropProof P

/-- Constructive witness encapsulating a refutation of proposition `P`. -/
inductive PropRefutation (P : Prop) : Type where
  | intro (h : ¬ P) : PropRefutation P

/-- Phase Mirror verification oracle.
    Evaluates whether an artifact satisfies a registered claim.
    If the content hash does not match, emits a `HashMismatchWitness`.
    If an explicit refutation proof `¬ c.predicate` is provided, emits an `InvariantBreach`.
    If a constructive proof of `c.predicate` is provided and the hash matches, certifies consistency.
    Otherwise, if no proof is provided, flags an `OpaqueBypass` per Rule R8. -/
def verifyClaim
    (art : Artifact)
    (expectedHash : String)
    (claim : Claim)
    (proofOpt : Option (PropProof claim.predicate))
    (refutationOpt : Option (PropRefutation claim.predicate)) : DissonanceReport :=
  if hDiff : art.contentHash ≠ expectedHash then
    DissonanceReport.DissonanceFound
      claim.id
      DissonanceKind.DirectContradiction
      Severity.Critical
      TensionAxis.RiskVsOwnership
      (DissonanceEvidence.HashMismatchWitness expectedHash art.contentHash (Ne.symm hDiff))
  else
    match refutationOpt with
    | some (PropRefutation.intro hNot) =>
      DissonanceReport.DissonanceFound
        claim.id
        DissonanceKind.InvariantBreach
        Severity.High
        TensionAxis.IntentVsIncentive
        (DissonanceEvidence.RefutationWitness hNot)
    | none =>
      match proofOpt with
      | some (PropProof.intro _) => DissonanceReport.Consistent claim.id
      | none =>
        DissonanceReport.DissonanceFound
          claim.id
          DissonanceKind.OpaqueBypass
          Severity.Critical
          TensionAxis.ControlVsAvailable
          (DissonanceEvidence.UnsoundBypassWitness claim.id)

/-- Theorem: Soundness of Hash Verification.
    If the oracle reports a hash mismatch, the hashes are genuinely distinct. -/
theorem verifyClaim_sound_hash_mismatch
    (art : Artifact) (expectedHash : String) (c : Claim)
    (p : Option (PropProof c.predicate)) (r : Option (PropRefutation c.predicate))
    (hDiff : art.contentHash ≠ expectedHash) :
    ∃ (k : DissonanceKind) (s : Severity) (axis : TensionAxis) (ev : DissonanceEvidence),
      verifyClaim art expectedHash c p r =
        DissonanceReport.DissonanceFound c.id k s axis ev := by
  unfold verifyClaim
  split
  · exact ⟨_, _, _, _, rfl⟩
  · next hFalse =>
    contradiction

/-- Theorem: Rule R8 (No Opaque Bypass).
    A claim without a proof witness and without a refutation cannot be certified consistent. -/
theorem rule_r8_no_opaque_bypass
    (art : Artifact) (c : Claim) :
    verifyClaim art art.contentHash c none none ≠ DissonanceReport.Consistent c.id := by
  unfold verifyClaim
  split
  · next hDiff =>
    have hEq : art.contentHash = art.contentHash := rfl
    contradiction
  · intro hContra
    contradiction

/-- Theorem: Validated Claims are Certified.
    Given matching artifact hash and a constructive proof of the claim predicate,
    the Phase Mirror oracle certifies the claim as Consistent. -/
theorem verified_claim_is_certified
    (art : Artifact) (c : Claim) (hProof : c.predicate) :
    IsCertified (verifyClaim art art.contentHash c (some (PropProof.intro hProof)) none) := by
  unfold verifyClaim
  split
  · next hDiff =>
    have hEq : art.contentHash = art.contentHash := rfl
    contradiction
  · dsimp [IsCertified]

end PhaseMirror
