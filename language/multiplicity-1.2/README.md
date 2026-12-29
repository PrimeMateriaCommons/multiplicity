# Multiplicity Base-State Module

**Source of Truth:** [The mathematics of multiplicity.md](./The%20mathematics%20of%20multiplicity.md)

## Structure
One structure (`Multiset X := X → ℕ`), three realization functors from the free commutative monoid (multiset) monad:
1. **Arithmetic (FTA):** `multiset monad → commutative ring` (prime-indexed exponent vectors).
2. **Representation Theory (Peter–Weyl):** `multiset monad → representations of G` (`m : Irr(G) → ℕ`).
3. **Physics (Spin):** `multiset monad → Hilb` (`2S + 1 = dim V_S = degeneracy = multiplicity`).

## Claim-Level Split
- **Proven (Identification):** `MultiplicityHost.lean` kernel-checks the `Multiset` definition, `RealizationFunctor`s, and `spin_degeneracy_is_multiplicity` (`2S + 1`).
- **Position (Not Theorem):** Multiplicity as the ontological primitive.

## Build
```bash
lake build
```
