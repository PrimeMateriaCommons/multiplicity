# Reflexivity

## Core definition

**Reflexivity** is the property of a relation $R$ on a set $X$ whereby every element is related to itself:

$$\forall x \in X,\; x\,R\,x.$$

For **equality** ($=$), reflexivity is the axiom $\forall x,\; x = x$ — one of the three properties (with symmetry and transitivity) that characterize equality as an equivalence relation.

## In type theory / Lean (the sense used in this session)

Reflexivity is the **introduction rule for the identity type**. For a type $A$ and a term $t : A$:

$$\mathrm{refl}_t : t =_A t.$$

In Lean 4, the tactic `rfl` (and `reflexivity`) closes a goal `a = b` **when `a` and `b` are definitionally equal** — i.e. when they reduce to the same term after unfolding definitions, β/δ-reduction, and ι-reduction (match/recursor computation). It is a *decision procedure for definitional equality*, not a theorem prover:

- `rfl` proves `2 + 2 = 4` (both reduce to `4`).
- `rfl` proves `f x = f x`.
- `rfl` does **not** prove `n + 0 = n` for a symbolic `n` (needs induction), nor `a = b` for two distinct closed terms.

It is the **weakest** proof term in the system — kernel acceptance of a `rfl` proof checks only that the two sides are definitionally equal, nothing more.

## Why this mattered in the LexLean work

The three `Main.lex.tex` theorems — `prismpm_reads_av_envelope (… → true)`, `prismpm_verifies_kappa_and_ml_dsa_87_sig (kappaOk=false → false)`, `prismpm_refuses_invalid_av_with_exit_1 (sigOk=false → exitCode = 1)` — were proved by `reflexivity{}`. Composing with the facts from that turn:

- Each goal unfolds to `def`-body vs. `def`-body and reduces to the same term → `rfl` accepts.
- The proofs are therefore **definitional restatements** — they show the Lean `def` equals itself, not that the definition is *true of the Rust binary*. `sigOk` is an abstract `Bool` the Lean model takes as input; `cli.rs` never computes it; `exitCode` models `1` while `cli.rs` exits `2`.
- The first substantive theorem (`Kuramoto.DeterministicCore`, `det_separation_when_locked_is_zero`) had no definitional path — `reflexivity{}` unfolded definitions until the kernel hit `LLV7002 max recursion depth` and rejected the proof. `rfl` fails on a non-definitional claim by construction.

So "proved by reflexivity" in that record means precisely: **the kernel checked that the two sides of the equation are definitionally equal** — the weakest kernel-accepted claim, and no evidence of the semantic property the theorem's name implies.

## Other senses (for completeness, not used here)

- **Relation theory**: a relation $R$ is reflexive iff $\forall x \in X,\, xRx$; irreflexive iff $\forall x,\, \neg(xRx)$. (Equality is reflexive; "less than" is irreflexive; "≤" is reflexive.)
- **Logic / philosophy**: a statement is reflexive if it refers to itself (self-reference; e.g. "this sentence is true"). Distinct from the mathematical sense; not what the Lean `rfl` means.
- **In algebra**: a reflexive module / reflexive space / reflexive sheaf — each has its own technical definition (e.g. a module $M$ is reflexive if $M \cong M^{**}$), unrelated to equality reflexivity. The name overlaps; the concepts do not.

**One line**: reflexivity is the axiom $x = x$ / the identity-type introduction rule `refl : t = t`; operationally in Lean, the tactic `rfl` that closes a goal by checking definitional equality — the weakest kernel-accepted proof, and the reason a `reflexivity{}` "proof" of a substantive theorem proves nothing beyond the definition unfolding to itself.
