import Foundations.PeanoN.Prime

/-!
# Controlled Natural Language (CNL) Compiler — Core Pipeline (ADR-003)

Formalizes the mathematical foundation of the Controlled Natural Language (CNL) compiler
over Phase Mirror and PIRTM:
1. **Lexical Anchor Table**: Maps domain tokens strictly to prime numbers $p \in \mathbb{P}$.
2. **Operator Indexing & Negation Prohibition**:
   - `Ap(1)` is forbidden: Natural language negation cannot expand unbounded state
     (prohibited by invariant `L0_08_PrimeOneForbidden`).
   - Retraction is modeled algebraically via `Ap(19)` (`Revoke`).
3. **MOCWord & Stratum Boundaries**:
   - Sequential composition of prime operators into discrete strata.
4. **Dialogue Frames**:
   - Monotonic assertion and bounded algebraic retraction.
-/

namespace CNL

open Foundations.PeanoN.Nat

/-- Dialogue mode for multi-turn conversational interaction. -/
inductive DialogueMode where
  | Assert  : DialogueMode
  | Retract : DialogueMode
  deriving DecidableEq, Repr, Inhabited

/-- An atomic prime-indexed operator `Ap(p)`. -/
structure PrimeOperator where
  primeIndex : Foundations.PeanoN.Nat
  isPrime    : Prime primeIndex

/-- Invariant L0_08: An operator index is permitted if and only if it is a valid prime. -/
def IsPermittedPrimeIndex (p : Foundations.PeanoN.Nat) : Prop :=
  Prime p

/-- Theorem: Prime 1 is never a permitted prime operator index (ADR-003 limit L0_08). -/
theorem prime_one_strictly_forbidden : ¬ IsPermittedPrimeIndex one :=
  not_prime_one

/-- Lexical token binding in the Lexical Anchor Table. -/
structure LexicalBinding where
  token      : String
  primeIndex : Foundations.PeanoN.Nat
  permitted  : IsPermittedPrimeIndex primeIndex

/-- A MOCWord is a finite sequence of verified prime operators. -/
structure MOCWord where
  operators : List PrimeOperator

/-- Stratum boundary enclosing an aggregated word into an auditable evaluation block. -/
structure StratumBoundary where
  word      : MOCWord
  mode      : DialogueMode
  stratumId : Foundations.PeanoN.Nat

/-- Dialogue frame managing multi-turn conversational state without memory leaks. -/
structure DialogueFrame where
  history : List StratumBoundary
  depth   : Foundations.PeanoN.Nat

/-- Initial empty dialogue frame. -/
def emptyDialogueFrame : DialogueFrame :=
  ⟨[], zero⟩

/-- Append a valid stratum boundary to the dialogue frame. -/
def pushStratum (frame : DialogueFrame) (s : StratumBoundary) : DialogueFrame :=
  ⟨s :: frame.history, succ frame.depth⟩

end CNL
