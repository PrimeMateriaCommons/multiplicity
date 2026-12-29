import Multiplicity.MOC.Core
import Multiplicity.MOC.GeniusWrapper
import Init.Data.List.Basic

/-!
# Multiplicity.MOC.ThresholdPWEH — Multi-Party Threshold PWEH Sealing (ADR-0209)

Formalizes the $t$-of-$n$ threshold signature verification logic governing
PWEH linear state trace commits under receipt `FOUNDRY-PHASE3-THRESHOLD-v1.0`.

Characteristics:
* **Zero Mathlib Dependencies**: Standard prelude / core Lean primitives only.
* **Axiom-Clean Logic**: Restricted to `{propext, Classical.choice, Quot.sound}`. Zero `sorry`.
* **Quorum Invariance**: Proves that less than $t$ unique signing shares strictly cannot advance trace.

Governing artifacts:
* `docs/adr/accepted/ADR-0209-Multi-Party-Threshold-PWEH-Sealing.md`
* `crates/pirtm-gateway/src/threshold_pweh.rs`
-/

namespace Multiplicity.MOC

/-- Dedup function over DecidableEq lists without Mathlib. -/
def dedup {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if xs.contains x then dedup xs else x :: dedup xs

/-- Threshold signing configuration: t-of-n threshold quorum. -/
structure ThresholdConfig where
  threshold : Nat
  total_signers : Nat
  threshold_pos : 0 < threshold
  threshold_le_total : threshold ≤ total_signers
deriving DecidableEq, Repr

/-- Participant identifier in the threshold validator federation. -/
structure ParticipantId where
  index : Nat
  valid : 0 < index
deriving DecidableEq, Repr

/-- Partial signature contribution from participant i. -/
structure PartialSignature where
  signer : ParticipantId
  partial_scalar : UInt64
deriving DecidableEq, Repr

/-- Aggregated threshold signature securing the PWEH leaf. -/
structure AggregatedThresholdSignature where
  commitment_point : UInt64
  aggregated_response : UInt64
  signers : List ParticipantId
deriving DecidableEq, Repr

/-- Quorum validity decision function: requires at least `threshold` unique signers. -/
def is_quorum_satisfied (cfg : ThresholdConfig) (signers : List ParticipantId) : Bool :=
  decide (cfg.threshold ≤ (dedup signers).length)

/-- Soundness theorem: an approved quorum guarantees at least `threshold` unique shares. -/
theorem quorum_soundness (cfg : ThresholdConfig) (signers : List ParticipantId)
    (h : is_quorum_satisfied cfg signers = true) :
    cfg.threshold ≤ (dedup signers).length := by
  unfold is_quorum_satisfied at h
  simp only [decide_eq_true_iff] at h
  exact h

/-- Fail-closed theorem: empty signers list strictly fails quorum verification. -/
theorem quorum_empty_fails (cfg : ThresholdConfig) :
    is_quorum_satisfied cfg [] = false := by
  unfold is_quorum_satisfied dedup
  simp only [decide_eq_false_iff_not]
  have ht := cfg.threshold_pos
  intro h
  have : List.length ([] : List ParticipantId) = 0 := rfl
  omega

/-- Fail-closed theorem: fewer than `threshold` unique signers strictly fails quorum verification. -/
theorem quorum_insufficient_shares (cfg : ThresholdConfig) (signers : List ParticipantId)
    (h_lt : (dedup signers).length < cfg.threshold) :
    is_quorum_satisfied cfg signers = false := by
  unfold is_quorum_satisfied
  simp only [decide_eq_false_iff_not]
  omega

/-- Quorum sufficiency theorem: at least `threshold` unique signers satisfies verification. -/
theorem quorum_sufficient_shares (cfg : ThresholdConfig) (signers : List ParticipantId)
    (h_ge : cfg.threshold ≤ (dedup signers).length) :
    is_quorum_satisfied cfg signers = true := by
  unfold is_quorum_satisfied
  simp only [decide_eq_true_iff]
  exact h_ge

/-- Threshold-sealed PWEH leaf record. -/
structure ThresholdSealedLeaf where
  leaf : PWEHLeaf
  threshold_sig : AggregatedThresholdSignature
  config : ThresholdConfig
  quorum_verified : is_quorum_satisfied config threshold_sig.signers = true
deriving Repr

/-- Determinism of quorum evaluation. -/
theorem quorum_evaluation_deterministic (cfg : ThresholdConfig) (s1 s2 : List ParticipantId)
    (h : s1 = s2) : is_quorum_satisfied cfg s1 = is_quorum_satisfied cfg s2 := by
  rw [h]

end Multiplicity.MOC
