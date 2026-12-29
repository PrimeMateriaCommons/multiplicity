/-!
# Multiplicity.Quiver.PathAlgebra — Gabriel-Bounded Path Algebras and Cyclic Quiver Contractivity (ADR-0178 GP1)
-/

namespace Multiplicity.Quiver

/-- Core directed graph primitive matching ADR-0177 zero-mathlib signature. -/
structure Quiver (V : Type) (E : Type) where
  src : E → V
  tgt : E → V

/-- Inductive path over a Quiver, representing sequences of composable arrows. -/
inductive QuiverPath {V E : Type} (Q : Quiver V E) : V → V → Type where
  | nil  (v : V) : QuiverPath Q v v
  | cons {u v w : V} (e : E) (h_src : Q.src e = u) (h_tgt : Q.tgt e = v)
         (p : QuiverPath Q v w) : QuiverPath Q u w

/-- Concatenation of two valid quiver paths (Path Algebra multiplication). -/
def QuiverPath.comp {V E : Type} {Q : Quiver V E} {u v w : V}
    (p : QuiverPath Q u v) (q : QuiverPath Q v w) : QuiverPath Q u w :=
  match p with
  | .nil _ => q
  | .cons e hs ht rest => .cons e hs ht (rest.comp q)

/-- Length of a quiver path (number of arrow transitions). -/
def QuiverPath.length {V E : Type} {Q : Quiver V E} {u v : V} : QuiverPath Q u v → Nat
  | .nil _ => 0
  | .cons _ _ _ rest => 1 + rest.length

/-- Theorem: Path concatenation is strictly associative. -/
theorem QuiverPath.comp_assoc {V E : Type} {Q : Quiver V E} {u v w x : V}
    (p : QuiverPath Q u v) (q : QuiverPath Q v w) (r : QuiverPath Q w x) :
    (p.comp q).comp r = p.comp (q.comp r) := by
  induction p with
  | nil _ => rfl
  | cons e hs ht rest ih =>
    dsimp [QuiverPath.comp]
    rw [ih]

/-- Theorem: Path length is additive under path concatenation. -/
theorem QuiverPath.length_comp {V E : Type} {Q : Quiver V E} {u v w : V}
    (p : QuiverPath Q u v) (q : QuiverPath Q v w) :
    (p.comp q).length = p.length + q.length := by
  induction p with
  | nil _ =>
    dsimp [QuiverPath.comp, QuiverPath.length]
    rw [Nat.zero_add]
  | cons e hs ht rest ih =>
    dsimp [QuiverPath.comp, QuiverPath.length]
    rw [ih]
    omega

/-- Zero-Relation Truncation Ideal: bounds maximum permissible path hops. -/
def WithinTruncationIdeal {V E : Type} {Q : Quiver V E} {u v : V}
    (p : QuiverPath Q u v) (cutoff : Nat) : Prop :=
  p.length ≤ cutoff

/-- Integer State Space with capacity bound for zero-FPU contractivity. -/
structure BoundedIntSpace where
  val : Int
  bound : Int
  h_nonneg : 0 ≤ bound
  h_bounded : -bound ≤ val ∧ val ≤ bound

/-- Contractive operator scaled by integer attenuation factor (|w| ≤ 1). -/
def applyUnitAttenuation (s : Int) (w : Int) : Int :=
  s * w

/-- Theorem: Unit-bounded integer scaling preserves symmetric capacity bounds. -/
theorem unit_attenuation_preserves_bound (s bound : Int) (h_low : -bound ≤ s) (h_high : s ≤ bound) :
    -bound ≤ applyUnitAttenuation s 1 ∧ applyUnitAttenuation s 1 ≤ bound ∧
    -bound ≤ applyUnitAttenuation s 0 ∧ applyUnitAttenuation s 0 ≤ bound ∧
    -bound ≤ applyUnitAttenuation s (-1) ∧ applyUnitAttenuation s (-1) ≤ bound := by
  dsimp [applyUnitAttenuation]
  omega

/-- Accumulator for evaluating a path without truncation check. -/
def evalPathAcc {V E : Type} {Q : Quiver V E} {u v : V}
    (weight : E → Int) (p : QuiverPath Q u v) (init : Int) : Int :=
  match p with
  | .nil _ => init
  | .cons e _ _ rest => evalPathAcc weight rest (init * weight e)

/-- Multi-hop path attenuation with zero-relation truncation at `cutoff`. -/
def evalTruncatedPath {V E : Type} {Q : Quiver V E} {u v : V}
    (weight : E → Int) (cutoff : Nat) (p : QuiverPath Q u v) (init : Int) : Int :=
  if p.length > cutoff then
    0
  else
    evalPathAcc weight p init

/-- Theorem: Any path exceeding the Nilpotent Ideal cutoff evaluates identically to zero. -/
theorem truncated_ideal_annihilates {V E : Type} {Q : Quiver V E} {u v : V}
    (weight : E → Int) (cutoff : Nat) (p : QuiverPath Q u v) (init : Int)
    (h_exceed : p.length > cutoff) :
    evalTruncatedPath weight cutoff p init = 0 := by
  dsimp [evalTruncatedPath]
  split
  · rfl
  · contradiction

/-- Gabriel Tits Quadratic Form for a 2-vertex, 1-edge quiver (A2 Dynkin archetype):
    q(d1, d2) = d1^2 + d2^2 - d1*d2. -/
def titsFormA2 (d1 d2 : Int) : Int :=
  d1 * d1 + d2 * d2 - d1 * d2

/-- Helper: Any integer square is non-negative. -/
theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  cases Int.le_total 0 z with
  | inl h => exact Int.mul_nonneg h h
  | inr h =>
    have h_neg : 0 ≤ -z := by omega
    have h_sq : 0 ≤ (-z) * (-z) := Int.mul_nonneg h_neg h_neg
    rw [Int.neg_mul_neg z z] at h_sq
    exact h_sq

/-- Symmetry of titsFormA2 under variable swap. -/
theorem titsFormA2_comm (d1 d2 : Int) : titsFormA2 d1 d2 = titsFormA2 d2 d1 := by
  dsimp [titsFormA2]
  rw [Int.mul_comm d1 d2]
  omega

/-- Invariance of titsFormA2 under simultaneous negation. -/
theorem titsFormA2_neg (d1 d2 : Int) : titsFormA2 (-d1) (-d2) = titsFormA2 d1 d2 := by
  dsimp [titsFormA2]
  rw [Int.neg_mul_neg d1 d1, Int.neg_mul_neg d2 d2, Int.neg_mul_neg d1 d2]

/-- Non-negativity for ordered non-negative dimensions 0 ≤ d1 ≤ d2. -/
theorem titsFormA2_nonneg_of_le (d1 d2 : Int) (h1 : 0 ≤ d1) (h12 : d1 ≤ d2) :
    0 ≤ titsFormA2 d1 d2 := by
  dsimp [titsFormA2]
  have h_sq1 := sq_nonneg d1
  have h_sub : 0 ≤ d2 - d1 := by omega
  have h_d2 : 0 ≤ d2 := by omega
  have h_prod : 0 ≤ d2 * (d2 - d1) := Int.mul_nonneg h_d2 h_sub
  have h_id : d1 * d1 + d2 * d2 - d1 * d2 = d1 * d1 + d2 * (d2 - d1) := by
    rw [Int.mul_sub, Int.mul_comm d2 d1]
    omega
  rw [h_id]
  exact Int.add_nonneg h_sq1 h_prod

/-- Non-negativity for all non-negative dimensions 0 ≤ d1 and 0 ≤ d2. -/
theorem titsFormA2_nonneg_of_nonneg (d1 d2 : Int) (h1 : 0 ≤ d1) (h2 : 0 ≤ d2) :
    0 ≤ titsFormA2 d1 d2 := by
  cases Int.le_total d1 d2 with
  | inl h12 => exact titsFormA2_nonneg_of_le d1 d2 h1 h12
  | inr h21 =>
    rw [titsFormA2_comm]
    exact titsFormA2_nonneg_of_le d2 d1 h2 h21

/-- Theorem: The Tits quadratic form for A2 is non-negative for all integer dimensions. -/
theorem titsFormA2_nonneg (d1 d2 : Int) : 0 ≤ titsFormA2 d1 d2 := by
  cases Int.le_total 0 d1 with
  | inl h1 =>
    cases Int.le_total 0 d2 with
    | inl h2 => exact titsFormA2_nonneg_of_nonneg d1 d2 h1 h2
    | inr h2 =>
      -- d1 ≥ 0, d2 ≤ 0: d1 * d2 ≤ 0, so - d1 * d2 ≥ 0
      dsimp [titsFormA2]
      have h_sq1 := sq_nonneg d1
      have h_sq2 := sq_nonneg d2
      have h_sq_sum := Int.add_nonneg h_sq1 h_sq2
      have h_neg2 : 0 ≤ -d2 := by omega
      have h_cross : 0 ≤ d1 * (-d2) := Int.mul_nonneg h1 h_neg2
      rw [Int.mul_neg] at h_cross
      -- h_cross: 0 ≤ -(d1 * d2)
      have h_id : d1 * d1 + d2 * d2 - d1 * d2 = (d1 * d1 + d2 * d2) + -(d1 * d2) := by omega
      rw [h_id]
      exact Int.add_nonneg h_sq_sum h_cross
  | inr h1 =>
    cases Int.le_total 0 d2 with
    | inl h2 =>
      -- d1 ≤ 0, d2 ≥ 0: use symmetry
      rw [titsFormA2_comm]
      dsimp [titsFormA2]
      have h_sq1 := sq_nonneg d1
      have h_sq2 := sq_nonneg d2
      have h_sq_sum := Int.add_nonneg h_sq2 h_sq1
      have h_neg1 : 0 ≤ -d1 := by omega
      have h_cross : 0 ≤ d2 * (-d1) := Int.mul_nonneg h2 h_neg1
      rw [Int.mul_neg] at h_cross
      have h_id : d2 * d2 + d1 * d1 - d2 * d1 = (d2 * d2 + d1 * d1) + -(d2 * d1) := by omega
      rw [h_id]
      exact Int.add_nonneg h_sq_sum h_cross
    | inr h2 =>
      -- d1 ≤ 0, d2 ≤ 0: negate both
      have h_neg1 : 0 ≤ -d1 := by omega
      have h_neg2 : 0 ≤ -d2 := by omega
      rw [← titsFormA2_neg d1 d2]
      exact titsFormA2_nonneg_of_nonneg (-d1) (-d2) h_neg1 h_neg2

end Multiplicity.Quiver
