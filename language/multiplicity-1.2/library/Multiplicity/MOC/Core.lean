import Init.Data.Int.Basic
import Init.Data.Int.Order
import Init.Data.Nat.Basic
import Init.Data.List.Basic

/-!
# Multiplicity.MOC.Core — Axiom-Clean Quantum-Calculator Core Engine (ADR-0203)

Formalizes the trusted verification core for the Multiplicity Hybrid-Quantum
Calculator under receipt `PRISMPM-PWEH-GATE-v1.0`.

Characteristics:
* **Zero Mathlib Dependencies**: Standard prelude / core Lean primitives only.
* **Axiom-Clean Logic**: Restricted to standard core foundations `{propext, Classical.choice, Quot.sound}`. Zero `sorry`.
* **Exact Rational Substrate (`ExactRat`)**: Prevents floating-point drift across heterogeneous compute hardware.
* **Prime Multiplicity Infrastructure**: PrimeIndex and MultiplicityVector for prime-supported channels $\ell^2(\mathcal{P})$.
* **MOC Syntax Tree (`MOCTerm`)**: Canonical inductive operator calculus terms.
* **Contractivity & Policy Predicates**: Machine-checked Banach contraction and commutator budget bounds.
* **Deterministic Interlock**: Executable `verify_state_transition` emitting deterministic `VerificationVerdict`.
* **Discrete Metric Completeness & Contraction Mapping**: Machine-checked Banach fixed-point uniqueness and finite stabilization.

Governing artifacts:
* `docs/adr/accepted/ADR-0201-Hybrid-Quantum-Calculator-Architecture.md`
* `docs/adr/accepted/ADR-0202-Gateway-Verification-Boundary-Lawfulness-Tuple.md`
* `docs/adr/accepted/ADR-0203-Axiom-Clean-Lean4-MOC-Core.md`
* `schemas/lawfulness_tuple.schema.json`
-/

namespace Multiplicity.MOC

/-! ## 1. Exact Rational Substrate (`ExactRat`) -/

/-- An exact rational number representing `num / den` with strictly positive denominator. -/
structure ExactRat where
  num : Int
  den : Nat
  den_pos : 0 < den
deriving DecidableEq, Repr

namespace ExactRat

/-- The exact rational zero `0 / 1`. -/
def zero : ExactRat where
  num := 0
  den := 1
  den_pos := Nat.zero_lt_one

/-- The exact rational one `1 / 1`. -/
def one : ExactRat where
  num := 1
  den := 1
  den_pos := Nat.zero_lt_one

/-- Exact rational comparison `a ≤ b` defined as `a.num * b.den ≤ b.num * a.den`. -/
def le (a b : ExactRat) : Bool :=
  decide (a.num * (b.den : Int) ≤ b.num * (a.den : Int))

/-- Exact rational strict inequality `a < b` defined as `a.num * b.den < b.num * a.den`. -/
def lt (a b : ExactRat) : Bool :=
  decide (a.num * (b.den : Int) < b.num * (a.den : Int))

/-- Exact rational addition. -/
def add (a b : ExactRat) : ExactRat where
  num := a.num * (b.den : Int) + b.num * (a.den : Int)
  den := a.den * b.den
  den_pos := Nat.mul_pos a.den_pos b.den_pos

/-- Exact rational subtraction. -/
def sub (a b : ExactRat) : ExactRat where
  num := a.num * (b.den : Int) - b.num * (a.den : Int)
  den := a.den * b.den
  den_pos := Nat.mul_pos a.den_pos b.den_pos

/-- Exact rational multiplication. -/
def mul (a b : ExactRat) : ExactRat where
  num := a.num * b.num
  den := a.den * b.den
  den_pos := Nat.mul_pos a.den_pos b.den_pos

/-- Reflexivity of `ExactRat.le`. -/
theorem le_refl (a : ExactRat) : le a a = true := by
  simp [le]

/-- Asymmetry bridge: strict inequality precludes reverse weak inequality. -/
theorem not_le_of_lt {a b : ExactRat} (h : lt a b = true) : le b a = false := by
  unfold lt at h
  unfold le
  simp only [decide_eq_true_iff] at h
  simp only [decide_eq_false_iff_not]
  omega

/-- Transitivity of `ExactRat.le`. -/
theorem le_trans {a b c : ExactRat} (hab : le a b = true) (hbc : le b c = true) :
    le a c = true := by
  unfold le at hab hbc ⊢
  simp only [decide_eq_true_iff] at hab hbc ⊢
  have hb : (0 : Int) < b.den := by have := b.den_pos; omega
  have hc_nonneg : 0 ≤ (c.den : Int) := by omega
  have ha_nonneg : 0 ≤ (a.den : Int) := by omega
  have h1 : (a.num * (b.den : Int)) * (c.den : Int) ≤ (b.num * (a.den : Int)) * (c.den : Int) :=
    Int.mul_le_mul_of_nonneg_right hab hc_nonneg
  have h2 : (b.num * (c.den : Int)) * (a.den : Int) ≤ (c.num * (b.den : Int)) * (a.den : Int) :=
    Int.mul_le_mul_of_nonneg_right hbc ha_nonneg
  have h1_rw : (a.num * (b.den : Int)) * (c.den : Int) = (a.num * (c.den : Int)) * (b.den : Int) := by
    have h1a : (a.num * (b.den : Int)) * (c.den : Int) = a.num * ((b.den : Int) * (c.den : Int)) := Int.mul_assoc a.num (b.den : Int) (c.den : Int)
    have h1b : (b.den : Int) * (c.den : Int) = (c.den : Int) * (b.den : Int) := Int.mul_comm (b.den : Int) (c.den : Int)
    have h1c : a.num * ((c.den : Int) * (b.den : Int)) = (a.num * (c.den : Int)) * (b.den : Int) := (Int.mul_assoc a.num (c.den : Int) (b.den : Int)).symm
    rw [h1a, h1b, h1c]
  have h2_mid : (b.num * (a.den : Int)) * (c.den : Int) = (b.num * (c.den : Int)) * (a.den : Int) := by
    have h2a : (b.num * (a.den : Int)) * (c.den : Int) = b.num * ((a.den : Int) * (c.den : Int)) := Int.mul_assoc b.num (a.den : Int) (c.den : Int)
    have h2b : (a.den : Int) * (c.den : Int) = (c.den : Int) * (a.den : Int) := Int.mul_comm (a.den : Int) (c.den : Int)
    have h2c : b.num * ((c.den : Int) * (a.den : Int)) = (b.num * (c.den : Int)) * (a.den : Int) := (Int.mul_assoc b.num (c.den : Int) (a.den : Int)).symm
    rw [h2a, h2b, h2c]
  have h2_rw : (c.num * (b.den : Int)) * (a.den : Int) = (c.num * (a.den : Int)) * (b.den : Int) := by
    have h3a : (c.num * (b.den : Int)) * (a.den : Int) = c.num * ((b.den : Int) * (a.den : Int)) := Int.mul_assoc c.num (b.den : Int) (a.den : Int)
    have h3b : (b.den : Int) * (a.den : Int) = (a.den : Int) * (b.den : Int) := Int.mul_comm (b.den : Int) (a.den : Int)
    have h3c : c.num * ((a.den : Int) * (b.den : Int)) = (c.num * (a.den : Int)) * (b.den : Int) := (Int.mul_assoc c.num (a.den : Int) (b.den : Int)).symm
    rw [h3a, h3b, h3c]
  rw [h1_rw, h2_mid] at h1
  rw [h2_rw] at h2
  have h_comb : (a.num * (c.den : Int)) * (b.den : Int) ≤ (c.num * (a.den : Int)) * (b.den : Int) :=
    Int.le_trans h1 h2
  exact Int.le_of_mul_le_mul_right h_comb hb

end ExactRat

/-! ## 2. Prime Multiplicity Infrastructure -/

/-- Prime index `p ≥ 2` selecting an invariant harmonic subspace in $\ell^2(\mathcal{P})$. -/
structure PrimeIndex where
  val : Nat
  ge_two : 2 ≤ val
deriving DecidableEq, Repr

/-- Concrete instance for prime 2. -/
def prime_two : PrimeIndex where
  val := 2
  ge_two := Nat.le_refl 2

/-- Concrete instance for prime 3. -/
def prime_three : PrimeIndex where
  val := 3
  ge_two := by decide

/-- Concrete instance for prime 5. -/
def prime_five : PrimeIndex where
  val := 5
  ge_two := by decide

/-- Multiplicity vector representing prime factors and powers in the channel basis. -/
structure MultiplicityVector where
  factors : List (PrimeIndex × Nat)
deriving DecidableEq, Repr

/-! ## 3. Canonical MOC Operator Syntax Tree (`MOCTerm`) -/

/-- Canonical inductive operators in the Multiplicity Operator Calculus. -/
inductive MOCTerm where
  /-- Identity endomorphism. -/
  | identity : MOCTerm
  /-- Prime-harmonic generator $A_p^k$. -/
  | prime_factor : PrimeIndex → Nat → MOCTerm
  /-- Tensor trace contraction along dimension $d$. -/
  | tensor_contract : Nat → MOCTerm
  /-- Regular homomorphism between discrete channel domains. -/
  | reg_hom : Nat → Nat → MOCTerm
  /-- Active Cognitive Entity (ACE) subspace projector. -/
  | ace_projector : Nat → MOCTerm
  /-- Sequential noncommutative composition $T_1 \circ T_2$. -/
  | compose : MOCTerm → MOCTerm → MOCTerm
deriving DecidableEq, Repr

/-- Word depth of a composite MOC term. -/
def MOCTerm.depth : MOCTerm → Nat
  | identity => 0
  | prime_factor _ _ => 1
  | tensor_contract _ => 1
  | reg_hom _ _ => 1
  | ace_projector _ => 1
  | compose t1 t2 => 1 + Nat.max (MOCTerm.depth t1) (MOCTerm.depth t2)

/-! ## 4. Contractivity and Policy Non-Commutation Predicates -/

/-- Banach fixed-point contractivity predicate: $q \le 1 - \varepsilon$ in $\mathbb{Q}$ with $\varepsilon > 0$. -/
def IsContractive (q eps : ExactRat) : Prop :=
  ExactRat.le q (ExactRat.sub ExactRat.one eps) = true ∧ 0 < eps.num

/-- Policy non-commutation budget predicate: $\|\Xi(P(u)) - P(\Xi u)\| \le \eta$ in $\mathbb{Q}$. -/
def IsWithinPolicyBudget (measured budget : ExactRat) : Prop :=
  ExactRat.le measured budget = true

/-- A contractive witness guarantees that the contraction ratio is strictly less than 1. -/
theorem contractivity_strictly_less_than_one {q eps : ExactRat}
    (h : IsContractive q eps) : ExactRat.lt q ExactRat.one = true := by
  rcases h with ⟨hle, hpos⟩
  unfold ExactRat.le ExactRat.sub ExactRat.one at hle
  unfold ExactRat.lt ExactRat.one
  simp only [decide_eq_true_iff] at hle ⊢
  simp at hle ⊢
  have hqden : (0 : Int) < q.den := by
    have := q.den_pos
    omega
  have hepsden : (0 : Int) < eps.den := by
    have := eps.den_pos
    omega
  have h_prod_pos : 0 < eps.num * (q.den : Int) := Int.mul_pos hpos hqden
  have h_dist : ((eps.den : Int) - eps.num) * (q.den : Int) =
                (eps.den : Int) * (q.den : Int) - eps.num * (q.den : Int) := by
    exact Int.sub_mul (eps.den : Int) eps.num (q.den : Int)
  rw [h_dist] at hle
  have h_strict : q.num * (eps.den : Int) < (q.den : Int) * (eps.den : Int) := by
    have h_comm : (eps.den : Int) * (q.den : Int) = (q.den : Int) * (eps.den : Int) := Int.mul_comm (eps.den : Int) (q.den : Int)
    rw [h_comm] at hle
    omega
  have h_nonneg : 0 ≤ (eps.den : Int) := by omega
  exact Int.lt_of_mul_lt_mul_right h_strict h_nonneg

/-! ## 5. Deterministic Executable Verification Interlock -/

/-- Verification verdict emitted by the gateway interlock. -/
inductive VerificationVerdict where
  | ACCEPT : VerificationVerdict
  | REJECT_NON_CONTRACTIVE : VerificationVerdict
  | REJECT_BUDGET_EXCEEDED : VerificationVerdict
  | REJECT_INVALID_WITNESS : VerificationVerdict
deriving DecidableEq, Repr

/-- Executable decision function verifying state transition legality. -/
def verify_state_transition (q eps measured budget : ExactRat) : VerificationVerdict :=
  if eps.num ≤ 0 then
    VerificationVerdict.REJECT_INVALID_WITNESS
  else if !(ExactRat.le q (ExactRat.sub ExactRat.one eps)) then
    VerificationVerdict.REJECT_NON_CONTRACTIVE
  else if !(ExactRat.le measured budget) then
    VerificationVerdict.REJECT_BUDGET_EXCEEDED
  else
    VerificationVerdict.ACCEPT

/-- Soundness theorem: `verify_state_transition` accepts if and only if both contractivity and policy budget hold. -/
theorem verify_state_transition_accept_iff (q eps measured budget : ExactRat) :
    verify_state_transition q eps measured budget = VerificationVerdict.ACCEPT ↔
    (IsContractive q eps ∧ IsWithinPolicyBudget measured budget) := by
  unfold verify_state_transition IsContractive IsWithinPolicyBudget
  split
  · rename_i h1
    simp
    intro _ hpos
    omega
  · rename_i h1
    split
    · rename_i h2
      have hq : ExactRat.le q (ExactRat.sub ExactRat.one eps) = false := by
        revert h2
        cases ExactRat.le q (ExactRat.sub ExactRat.one eps) <;> simp
      simp [hq]
    · rename_i h2
      split
      · rename_i h3
        have hb : ExactRat.le measured budget = false := by
          revert h3
          cases ExactRat.le measured budget <;> simp
        simp [hb]
      · rename_i h3
        have hpos : 0 < eps.num := by omega
        have hq : ExactRat.le q (ExactRat.sub ExactRat.one eps) = true := by
          revert h2
          cases ExactRat.le q (ExactRat.sub ExactRat.one eps) <;> simp
        have hb : ExactRat.le measured budget = true := by
          revert h3
          cases ExactRat.le measured budget <;> simp
        simp [hpos, hq, hb]

/-- Fail-closed soundness: an accepted verdict guarantees Banach contractivity. -/
theorem verify_state_transition_sound_contractive {q eps measured budget : ExactRat}
    (h : verify_state_transition q eps measured budget = VerificationVerdict.ACCEPT) :
    IsContractive q eps := by
  have ⟨hc, _⟩ := (verify_state_transition_accept_iff q eps measured budget).mp h
  exact hc

/-- Fail-closed soundness: an accepted verdict guarantees policy budget compliance. -/
theorem verify_state_transition_sound_policy {q eps measured budget : ExactRat}
    (h : verify_state_transition q eps measured budget = VerificationVerdict.ACCEPT) :
    IsWithinPolicyBudget measured budget := by
  have ⟨_, hp⟩ := (verify_state_transition_accept_iff q eps measured budget).mp h
  exact hp

/-! ## 6. Discrete Metric Space Completeness and Contraction Mapping Theorem (Banach Fixed-Point) -/

/-- A discrete metric space $(X, d)$ over the exact rational substrate `ExactRat`.
    Equipped with a minimal discrete separation quantum $\delta > 0$ (`quantum`),
    ensuring that distinct points are separated by at least $\delta$. -/
structure DiscreteMetricSpace (α : Type) where
  /-- Exact rational distance metric function. -/
  dist : α → α → ExactRat
  /-- Non-negativity of metric distances. -/
  dist_nonneg : ∀ (x y : α), 0 ≤ (dist x y).num
  /-- Identity of indiscernibles: distance to self is zero. -/
  dist_self : ∀ (x : α), dist x x = ExactRat.zero
  /-- Separation: zero distance implies identity. -/
  eq_of_dist_zero : ∀ (x y : α), dist x y = ExactRat.zero → x = y
  /-- Metric symmetry. -/
  dist_comm : ∀ (x y : α), dist x y = dist y x
  /-- Triangle inequality. -/
  dist_triangle : ∀ (x y z : α), ExactRat.le (dist x z) (ExactRat.add (dist x y) (dist y z)) = true
  /-- Minimal positive separation quantum $\delta$. -/
  quantum : ExactRat
  /-- Positivity of the discrete quantum. -/
  quantum_pos : 0 < quantum.num
  /-- Discrete separation gap: any two distinct points have distance at least `quantum`. -/
  discrete_gap : ∀ (x y : α), x ≠ y → ExactRat.le quantum (dist x y) = true

/-- Cauchy sequence condition in a metric space over `ExactRat`. -/
def IsCauchy {α : Type} (dist : α → α → ExactRat) (x : Nat → α) : Prop :=
  ∀ eps : ExactRat, 0 < eps.num → ∃ N : Nat, ∀ m n : Nat, N ≤ m → N ≤ n → ExactRat.lt (dist (x m) (x n)) eps = true

/-- Cauchy completeness in a discrete metric space: every Cauchy sequence stabilizes to a limit point. -/
def IsComplete {α : Type} (M : DiscreteMetricSpace α) : Prop :=
  ∀ x : Nat → α, IsCauchy M.dist x → ∃ x_lim : α, ∃ N : Nat, ∀ n : Nat, N ≤ n → x n = x_lim

/-- **Theorem 6.1 (Cauchy Sequence Finite Stabilization)**: In any discrete metric space with separation quantum $\delta > 0$,
    every Cauchy sequence is eventually constant. -/
theorem cauchy_stabilizes {α : Type} (M : DiscreteMetricSpace α) (x : Nat → α) (hc : IsCauchy M.dist x) :
    ∃ N : Nat, ∀ n : Nat, N ≤ n → x n = x N := by
  have ⟨N, hN⟩ := hc M.quantum M.quantum_pos
  refine ⟨N, ?_⟩
  intro n hn
  by_cases h_eq : x n = x N
  · exact h_eq
  · exfalso
    have h_gap := M.discrete_gap (x n) (x N) h_eq
    have h_lt := hN n N hn (Nat.le_refl N)
    have h_not := ExactRat.not_le_of_lt h_lt
    revert h_gap h_not
    cases ExactRat.le M.quantum (M.dist (x n) (x N)) <;> simp

/-- **Theorem 6.2 (Discrete Metric Space Completeness)**: Every discrete metric space is Cauchy-complete. -/
theorem discrete_metric_space_is_complete {α : Type} (M : DiscreteMetricSpace α) :
    IsComplete M := by
  intro x hc
  have ⟨N, hN⟩ := cauchy_stabilizes M x hc
  exact ⟨x N, N, hN⟩

/-- Strict contraction operator on a discrete metric space with Lipschitz ratio $q < 1$. -/
def IsStrictContraction {α : Type} (M : DiscreteMetricSpace α) (T : α → α) (q : ExactRat) : Prop :=
  ExactRat.lt q ExactRat.one = true ∧ 0 ≤ q.num ∧ ∀ x y, ExactRat.le (M.dist (T x) (T y)) (ExactRat.mul q (M.dist x y)) = true

/-- **Theorem 6.3 (Discrete Contraction Finite Termination)**: If the distance between an iterate and its image
    drops strictly below the separation quantum $\delta$, then $x$ is already an exact fixed point. -/
theorem step_lt_quantum_is_fixed_point {α : Type} (M : DiscreteMetricSpace α) (T : α → α) (x : α)
    (hlt : ExactRat.lt (M.dist x (T x)) M.quantum = true) : T x = x := by
  by_cases h_eq : T x = x
  · exact h_eq
  · exfalso
    have h_gap := M.discrete_gap (T x) x h_eq
    have hcomm := M.dist_comm (T x) x
    rw [hcomm] at h_gap
    have h_not := ExactRat.not_le_of_lt hlt
    revert h_gap h_not
    cases ExactRat.le M.quantum (M.dist x (T x)) <;> simp

/-- **Theorem 6.4 (Banach Fixed-Point Uniqueness)**: Any two fixed points of a strict contraction in a discrete metric space coincide. -/
theorem contraction_fixed_point_unique {α : Type} (M : DiscreteMetricSpace α) (T : α → α) (q : ExactRat)
    (hT : IsStrictContraction M T q) {x y : α} (hx : T x = x) (hy : T y = y) : x = y := by
  by_cases h_eq : x = y
  · exact h_eq
  · exfalso
    have h_gap := M.discrete_gap x y h_eq
    have h_le := hT.2.2 x y
    rw [hx, hy] at h_le
    have hq_lt := hT.1
    unfold ExactRat.le ExactRat.mul at h_le
    unfold ExactRat.lt ExactRat.one at hq_lt
    unfold ExactRat.le at h_gap
    simp only [decide_eq_true_iff] at h_le hq_lt h_gap
    have h_d_den_pos : (0 : Int) < (M.dist x y).den := by
      have := (M.dist x y).den_pos; omega
    have h_q_den_pos : (0 : Int) < q.den := by
      have := q.den_pos; omega
    have h_q_num_lt : q.num < (q.den : Int) := by omega
    have hq_num_pos := M.quantum_pos
    have h_lhs_pos : 0 < M.quantum.num * ((M.dist x y).den : Int) := Int.mul_pos hq_num_pos h_d_den_pos
    have h_gap_pos : 0 < (M.dist x y).num := by
      have h_rhs_pos : 0 < (M.dist x y).num * (M.quantum.den : Int) := by omega
      have : 0 ≤ (M.quantum.den : Int) := by omega
      cases (Classical.em (0 < (M.dist x y).num)) with
      | inl hp => exact hp
      | inr hnp =>
        have hle0 : (M.dist x y).num ≤ 0 := by omega
        have : (M.dist x y).num * (M.quantum.den : Int) ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg hle0 this
        omega
    push_cast at h_le
    have h_step : q.num * (M.dist x y).num < (q.den : Int) * (M.dist x y).num :=
      Int.mul_lt_mul_of_pos_right h_q_num_lt h_gap_pos
    have h_mult : (q.num * (M.dist x y).num) * ((M.dist x y).den : Int) <
                  ((q.den : Int) * (M.dist x y).num) * ((M.dist x y).den : Int) :=
      Int.mul_lt_mul_of_pos_right h_step h_d_den_pos
    have h_rw : ((q.den : Int) * (M.dist x y).num) * ((M.dist x y).den : Int) =
                (M.dist x y).num * ((q.den : Int) * (M.dist x y).den) := by
      calc ((q.den : Int) * (M.dist x y).num) * ((M.dist x y).den : Int)
        _ = (M.dist x y).num * (q.den : Int) * (M.dist x y).den := by rw [Int.mul_comm (q.den : Int) (M.dist x y).num]
        _ = (M.dist x y).num * ((q.den : Int) * (M.dist x y).den) := by rw [Int.mul_assoc]
    rw [h_rw] at h_mult
    omega

end Multiplicity.MOC
