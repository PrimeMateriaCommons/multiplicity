/-
  MultiplicityHost.lean
  Source of truth: The mathematics of multiplicity.md
  One structure (multiset M : X → Nat), three presentations:
    1. Arithmetic (FTA prime-indexed exponent vector)
    2. Representation theory (Peter-Weyl irrep multiplicity)
    3. Physics (SU(2) spin degeneracy 2S + 1)
-/

namespace MultiplicityHost

/-- A multiset over X is a multiplicity function M : X → Nat. -/
def Multiset (X : Type) := X → Nat

/-- Spin degeneracy for integer spin S: 2S + 1 = dim V_S = multiplicity. -/
def spinDegeneracy (S : Nat) : Nat := 2 * S + 1

/-- The three realization functors from the free commutative monoid (multiset) monad. -/
inductive RealizationFunctor where
  | ftaRing        -- multiset monad → commutative ring (FTA)
  | peterWeylRep   -- multiset monad → representations of G (Peter-Weyl)
  | hilbSpinSector -- multiset monad → Hilb (spin sector)
  deriving Repr, DecidableEq

/-- Identification theorem: spin degeneracy equals 2S + 1 (the irrep dimension / multiplicity). -/
theorem spin_degeneracy_is_multiplicity (S : Nat) :
    spinDegeneracy S = 2 * S + 1 := rfl

/-- Zero-spin sector has multiplicity 1 (singlet). -/
theorem singlet_multiplicity : spinDegeneracy 0 = 1 := rfl

end MultiplicityHost
