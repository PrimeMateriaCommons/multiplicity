import Multiplicity.MOC.Core
import Init.Data.UInt

/-!
# Multiplicity.MOC.GeniusWrapper — Terminal Refinement Loop & Candidate Interlock (ADR-0204)

Formalizes the Phase 2 Genius v2 candidate emission interlock for the Multiplicity
Hybrid-Quantum Calculator under receipt `PRISMPM-PWEH-GATE-v1.0` / `FOUNDRY-PHASE2-GENIUS-WRAPPER-v1.0`.

Capabilities:
* **Candidate Proposal Interface**: Structured `CandidateProposal` containing operator syntax tree,
  target prime channel, and exact rational contractivity/budget witnesses.
* **128-Bit Salted PWEH Leaf Logging**: Deterministic leaf hashing with 128-bit entropy salt
  ($\text{hi} \mathbin{\Vert} \text{lo}$) precluding replay and dictionary attacks.
* **Fail-Closed Zero Side-Effect Semantics**: Pure function `process_candidate_proposal` ensuring that
  any rejection (`REJECT_NON_CONTRACTIVE`, `REJECT_BUDGET_EXCEEDED`, `REJECT_INVALID_WITNESS`)
  leaves the PWEH trace state strictly unmodified.
* **Machine-Checked Soundness Theorems**:
  - `process_candidate_proposal_reject_preserves_trace`: Rejection guarantees zero trace mutation.
  - `process_candidate_proposal_accept_sound`: Acceptance guarantees contractivity and policy budget.
  - `process_candidate_proposal_accept_appends_leaf`: Acceptance appends exactly one verified leaf.

Governing artifacts:
* `docs/adr/accepted/ADR-0204-Terminal-Genius-Refinement-Engine.md`
* `docs/adr/accepted/PM-PWEH-EMIT-001_trace_atom_emission_path.md`
* `docs/adr/accepted/FOUNDRY-PHASE2-GENIUS-WRAPPER-v1.0_receipt.md`
-/

namespace Multiplicity.MOC

/-- A candidate proposal synthesized by the untrusted Genius v2 refinement workspace. -/
structure CandidateProposal where
  /-- Synthesized operator expression tree. -/
  term : MOCTerm
  /-- Target prime harmonic channel index $p \ge 2$. -/
  prime_channel : PrimeIndex
  /-- Contraction ratio witness $q \in \mathbb{Q}$. -/
  q : ExactRat
  /-- Certified stability margin $\varepsilon \in \mathbb{Q}_{>0}$. -/
  eps : ExactRat
  /-- Measured policy non-commutation norm $\|\Xi(P(u)) - P(\Xi u)\| \in \mathbb{Q}$. -/
  measured : ExactRat
  /-- Authorized non-commutation policy budget $\eta \in \mathbb{Q}$. -/
  budget : ExactRat
deriving DecidableEq, Repr

/-- 128-bit entropy salt represented as two 64-bit unsigned integers. -/
structure Salt128 where
  hi : UInt64
  lo : UInt64
deriving DecidableEq, Repr

/-- Verified PWEH linear trace atom leaf emitted upon acceptance. -/
structure PWEHLeaf where
  /-- Sequential monotonic step counter. -/
  step : Nat
  /-- 128-bit entropy salt. -/
  salt : Salt128
  /-- Depth of the committed operator syntax tree. -/
  term_depth : Nat
  /-- Prime channel index. -/
  prime_val : Nat
  /-- Preceding trace commitment hash. -/
  prev_hash : UInt64
  /-- Deterministic leaf hash. -/
  leaf_hash : UInt64
deriving DecidableEq, Repr

/-- Linear append-only trace log. -/
abbrev PWEHTrace := List PWEHLeaf

/-- Deterministic leaf hashing function mixing salt, step, operator depth, prime channel, and parent hash. -/
def compute_leaf_hash (salt : Salt128) (step : Nat) (term_depth : Nat) (prime_val : Nat) (prev_hash : UInt64) : UInt64 :=
  let h1 := salt.hi ^^^ (UInt64.ofNat step * 0x9E3779B97F4A7C15)
  let h2 := salt.lo ^^^ (UInt64.ofNat term_depth * 0xBF58476D1CE4E5B9)
  let h3 := prev_hash ^^^ (UInt64.ofNat prime_val * 0x94D049BB133111EB)
  h1 + h2 + h3

/-- Outcome of candidate proposal evaluation through the verification interlock. -/
structure ProposalResult where
  verdict : VerificationVerdict
  emitted_leaf : Option PWEHLeaf
  new_trace : PWEHTrace
deriving DecidableEq, Repr

/-- Non-bypassable compilation gate and candidate processor.
    Evaluates contractivity and policy budgets; emits a salted PWEH leaf upon acceptance,
    or enforces zero side-effect fail-closed drop upon rejection. -/
def process_candidate_proposal
    (trace : PWEHTrace)
    (proposal : CandidateProposal)
    (salt : Salt128)
    (current_state_hash : UInt64) : ProposalResult :=
  let v := verify_state_transition proposal.q proposal.eps proposal.measured proposal.budget
  match v with
  | VerificationVerdict.ACCEPT =>
    let step := trace.length + 1
    let leaf_h := compute_leaf_hash salt step (MOCTerm.depth proposal.term) proposal.prime_channel.val current_state_hash
    let leaf : PWEHLeaf := {
      step := step
      salt := salt
      term_depth := MOCTerm.depth proposal.term
      prime_val := proposal.prime_channel.val
      prev_hash := current_state_hash
      leaf_hash := leaf_h
    }
    { verdict := VerificationVerdict.ACCEPT, emitted_leaf := some leaf, new_trace := leaf :: trace }
  | rej =>
    -- Fail-closed: ZERO side-effects on state or trace
    { verdict := rej, emitted_leaf := none, new_trace := trace }

/-- **Theorem 2.1 (Fail-Closed Rejection Preserves Trace)**:
    If `process_candidate_proposal` rejects, the PWEH trace is identically preserved and no leaf is emitted. -/
theorem process_candidate_proposal_reject_preserves_trace
    (trace : PWEHTrace) (prop : CandidateProposal) (salt : Salt128) (h : UInt64)
    (h_not_accept : (process_candidate_proposal trace prop salt h).verdict ≠ VerificationVerdict.ACCEPT) :
    (process_candidate_proposal trace prop salt h).new_trace = trace ∧
    (process_candidate_proposal trace prop salt h).emitted_leaf = none := by
  unfold process_candidate_proposal at h_not_accept ⊢
  generalize h_v : verify_state_transition prop.q prop.eps prop.measured prop.budget = v at *
  cases v with
  | ACCEPT =>
    dsimp at h_not_accept
    contradiction
  | REJECT_NON_CONTRACTIVE =>
    dsimp
    exact ⟨rfl, rfl⟩
  | REJECT_BUDGET_EXCEEDED =>
    dsimp
    exact ⟨rfl, rfl⟩
  | REJECT_INVALID_WITNESS =>
    dsimp
    exact ⟨rfl, rfl⟩

/-- **Theorem 2.2 (Acceptance Soundness)**:
    If `process_candidate_proposal` emits `ACCEPT`, the candidate proposal satisfies both
    Banach contractivity and policy non-commutation budget. -/
theorem process_candidate_proposal_accept_sound
    (trace : PWEHTrace) (prop : CandidateProposal) (salt : Salt128) (h : UInt64)
    (h_acc : (process_candidate_proposal trace prop salt h).verdict = VerificationVerdict.ACCEPT) :
    IsContractive prop.q prop.eps ∧ IsWithinPolicyBudget prop.measured prop.budget := by
  unfold process_candidate_proposal at h_acc
  generalize h_v : verify_state_transition prop.q prop.eps prop.measured prop.budget = v at *
  cases v with
  | ACCEPT =>
    exact (verify_state_transition_accept_iff prop.q prop.eps prop.measured prop.budget).mp h_v
  | REJECT_NON_CONTRACTIVE =>
    dsimp at h_acc; contradiction
  | REJECT_BUDGET_EXCEEDED =>
    dsimp at h_acc; contradiction
  | REJECT_INVALID_WITNESS =>
    dsimp at h_acc; contradiction

/-- **Theorem 2.3 (Acceptance Appends Single Leaf)**:
    If `process_candidate_proposal` emits `ACCEPT`, exactly one verified PWEH leaf is appended to the trace. -/
theorem process_candidate_proposal_accept_appends_leaf
    (trace : PWEHTrace) (prop : CandidateProposal) (salt : Salt128) (h : UInt64)
    (h_acc : (process_candidate_proposal trace prop salt h).verdict = VerificationVerdict.ACCEPT) :
    (process_candidate_proposal trace prop salt h).new_trace.length = trace.length + 1 ∧
    (process_candidate_proposal trace prop salt h).emitted_leaf.isSome = true := by
  unfold process_candidate_proposal at h_acc ⊢
  generalize h_v : verify_state_transition prop.q prop.eps prop.measured prop.budget = v at *
  cases v with
  | ACCEPT =>
    dsimp
    exact ⟨rfl, rfl⟩
  | REJECT_NON_CONTRACTIVE =>
    dsimp at h_acc; contradiction
  | REJECT_BUDGET_EXCEEDED =>
    dsimp at h_acc; contradiction
  | REJECT_INVALID_WITNESS =>
    dsimp at h_acc; contradiction

end Multiplicity.MOC
