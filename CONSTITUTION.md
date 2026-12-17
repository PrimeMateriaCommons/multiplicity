# The Ξ-Constitution — Sovereign Contract Architecture (multiplicity.av)

**Version:** `0.1.0-pre-release`  
**DAG Root:** `sha256:f416cf166ca42e94fa69aa0d793a05572a19381277e4223e42a635ff864d6c83`  
**Current-Chain Verdict:** `NOT_EVALUATED`

## Foundational Invariants
1. **Local-First & Zero Remote Endpoints:** Default signing (`ML-DSA-87`, NIST FIPS 204) and verification operate offline.
2. **Fail-Closed Operation:** Missing keys, invalid signatures, non-contractive tensors (`||G||_1 >= 1`), or unstable Q-SQD bounds (`SILENCE_QUANTUM_NOISE`) halt execution.
3. **Verdict Discipline:** `NOT_EVALUATED` is preserved until a Phase 7 package is supplied and externally evaluated.

## Active Contract Structure (`contracts/*.av`)

| Contract ID | Phase | Description |
|---|---|---|
| `multiplicity-ontological-foundations` | S0 | Ontological Multiplicity Across Categorical, Physical, and Philosophical Domains — source-bound contract; compiles to language pack `lexlean.std.multiplicity@1.0.0`. |

## Runtime Library (`library/*.av`)

| Component | Type | Source Path |
|---|---|---|
| `multiplicity` | `lean-formal-module` | `library/multiplicity` |
| `library-lambda-m` | `formalization-shard` | `library/lambda-m` |
| `library-history` | `historical-canon` | `library/history` |
| `library-moon-shooting` | `experimental-moon-shot` | `library/moon-shooting` |
| `library-unsolved` | `open-problem-register` | `library/UNSOLVED` |
| `library-docs` | `reference-corpus` | `library/docs` |

## Language Pack (`language/multiplicity@1.0.0`)

Package: `lexlean.std.multiplicity@1.0.0`  
Tiers: exact / structural_count / conditional / position  
Axiom policy: `theory_kappa` (declared and hashed axiom cone)

- **Tier 1 — exact (12):** multiset, multiset_monad, fta_bijection, representation_ring, dim_spin_j, fock_space, k0_representation_ring, groz_gp_completion, semimodule_monad, giry_monad, provenance_semiring, peter_weyl — each carries `\\exactaxioms` whose declaration is checked against the recomputed axiom cone (S5.2 pattern); the forbidden set (`propext`, `Quot.sound`, `Classical.choice`, `sorryAx`, `*.native_decide.ax_*`) applies only to `\\noaxioms` entries — no Tier 1 entry claims `\\noaxioms`. `giry_monad` and `provenance_semiring` appear in the source paper's sections (§1 measure bridge, §2 provenance) but are not in the review's enumerated domain list; their Tier 1 placement rests on the transposition's assertion, not on the review's analysis.
- **Tier 2 — structural_count (5):** microcanonical_omega, entropy_boltzmann, kirchhoff_tau, effective_resistance, gutzwiller_trace — typed as count/structural_correspondence, not `M : X → ℕ`; no theorem obligation.
- **Tier 3 — conditional (3):** hilbert_polya, gue_pair_correlation, zeeman_illustration — annotated conditional/illustrative; no theorem obligation.
- **Position (1):** multiplicity_as_ontology — position note, not axiom, not theorem.
- **Total: 21 glossary entries.**

## Source-Anchor Binding (`.md` ↔ `.av`)

In `contracts/`, the human-readable `.md` spec is the **source layer** and `.av` is the **compiled anchor layer**:

- **Canonical `.md` bytes:** No UTF-8 BOM, LF-normalized (`\r\n` → `\n`), trailing whitespace stripped per line, single trailing `\n`.
- **Forward bind (`.av` → `.md`):** `.av` declares `source_path` and `source_hash == sha256(canonical(.md))`.
- **Reverse bind (`.md` → `.av`):** `.md` header declares `anchor` and `anchor_kappa == sha256(.av)`.
- **Audit enforcement (`scripts/audit.sh`):** Fails closed on any missing `source`/`anchor` target or hash mismatch (`stale bind`); warns on unanchored specs in progress.
