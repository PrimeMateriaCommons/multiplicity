/-!
# Multiplicity.Tropical.LambdaM — Formal Max-Plus Realization of Lambda_m and Gabriel Invariance
Zero-mathlib, zero-sorry Lean 4 kernel verification of tropical linear operators,
hypersurface predicates, and integer non-expansiveness.
-/

namespace Multiplicity.Tropical

/-- Fundamental two-sided maximum inequality for integers:
    max(a, b) - max(c, d) ≤ max(a - c, b - d). -/
theorem max_sub_max_le_max_sub (a b c d : Int) :
    max a b - max c d ≤ max (a - c) (b - d) := by
  omega

/-- Additive translation homogeneity for maximum: max(a + c, b + c) = max(a, b) + c. -/
theorem max_add_homog (a b c : Int) : max (a + c) (b + c) = max a b + c := by
  omega

/-- Monotonicity of the max-plus addition: a ≤ c ∧ b ≤ d → max a b ≤ max c d. -/
theorem max_monotone {a b c d : Int} (h1 : a ≤ c) (h2 : b ≤ d) : max a b ≤ max c d := by
  omega

/-- 2D Tropical Linear Operator Lambda_m step:
    (Lambda_m x)_0 = max (A00 + x0, A01 + x1)
    (Lambda_m x)_1 = max (A10 + x0, A11 + x1) -/
def lambda_m_step_2d (A : Fin 2 → Fin 2 → Int) (x : Fin 2 → Int) (i : Fin 2) : Int :=
  max (A i 0 + x 0) (A i 1 + x 1)

/-- Theorem: Lambda_m operator is strictly additive-homogeneous:
    Lambda_m (x + c*1) = (Lambda_m x) + c*1. -/
theorem lambda_m_additive_homog (A : Fin 2 → Fin 2 → Int) (x : Fin 2 → Int) (c : Int) (i : Fin 2) :
    lambda_m_step_2d A (fun j => x j + c) i = lambda_m_step_2d A x i + c := by
  dsimp [lambda_m_step_2d]
  have h0 : A i 0 + (x 0 + c) = (A i 0 + x 0) + c := by omega
  have h1 : A i 1 + (x 1 + c) = (A i 1 + x 1) + c := by omega
  rw [h0, h1]
  exact max_add_homog (A i 0 + x 0) (A i 1 + x 1) c

/-- Theorem: Lambda_m operator is monotone: x ≤ y → Lambda_m x ≤ Lambda_m y. -/
theorem lambda_m_monotone (A : Fin 2 → Fin 2 → Int) (x y : Fin 2 → Int)
    (hle : ∀ j, x j ≤ y j) (i : Fin 2) :
    lambda_m_step_2d A x i ≤ lambda_m_step_2d A y i := by
  dsimp [lambda_m_step_2d]
  apply max_monotone
  · have h0 : x 0 ≤ y 0 := hle 0
    omega
  · have h1 : x 1 ≤ y 1 := hle 1
    omega

/-- Definition: Tropical Hypersurface Predicate (Corner Locus) for coordinate i.
    A state x lies on the tropical hypersurface of component i iff the two branches tie. -/
def is_on_hypersurface_2d (A : Fin 2 → Fin 2 → Int) (x : Fin 2 → Int) (i : Fin 2) : Prop :=
  A i 0 + x 0 = A i 1 + x 1

/-- Definition: The global tropical hypersurface is the union of coordinate hypersurfaces. -/
def is_on_global_hypersurface (A : Fin 2 → Fin 2 → Int) (x : Fin 2 → Int) : Prop :=
  is_on_hypersurface_2d A x 0 ∨ is_on_hypersurface_2d A x 1

/-- Theorem: Off the hypersurface, the operator is locally strictly affine-linear. -/
theorem affine_linearity_in_chambers (A : Fin 2 → Fin 2 → Int) (x : Fin 2 → Int) (i : Fin 2) :
    (A i 0 + x 0 > A i 1 + x 1 → lambda_m_step_2d A x i = A i 0 + x 0) ∧
    (A i 0 + x 0 < A i 1 + x 1 → lambda_m_step_2d A x i = A i 1 + x 1) := by
  constructor
  · intro h
    dsimp [lambda_m_step_2d]
    omega
  · intro h
    dsimp [lambda_m_step_2d]
    omega

/-- Gabriel Capacity Boundedness: If matrix entries are bounded by [-B, 0]
    (representing non-positive log-attenuation |w| ≤ 1), then row differences
    are strictly bounded by 2B. -/
theorem row_difference_diameter_bounded (A : Fin 2 → Fin 2 → Int) (B : Int)
    (h_nonpos : ∀ i j, A i j ≤ 0) (h_bound : ∀ i j, -B ≤ A i j) :
    ∀ i j k, A i k - A j k ≤ B ∧ -B ≤ A i k - A j k := by
  intro i j k
  have hi_low := h_bound i k
  have hi_high := h_nonpos i k
  have hj_low := h_bound j k
  have hj_high := h_nonpos j k
  constructor <;> omega

end Multiplicity.Tropical
