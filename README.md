# multiplicity.av

Architecural Vectors (`.av`) transposition of the multiplicity project.

**Source of Truth:** `contracts/Multiplicity Ontological Foundations.md`  
**Language Pack:** `language/multiplicity@1.0.0` → `lexlean.std.multiplicity@1.0.0`  
**Current-Chain Verdict:** `NOT_EVALUATED`

## Structure

| Path | Purpose |
|---|---|
| `contracts/Multiplicity Ontological Foundations.md` | Source contract (canonical `.md`) |
| `contracts/multiplicity.av` | Compiled anchor (`.av` → `.md` binding) |
| `contracts/Multiplicity Matrix Vector Dynamics.md` | Source contract (canonical `.md`) |
| `contracts/multiplicity-matrix-vector-dynamics.av` | Compiled anchor (`.av` → `.md` binding) |
| `contracts/manifest.json` | Contracts manifest |
| `language/multiplicity@1.0.0/lexicon.toml` | Language pack manifest (`@1.0.0`, `theory_kappa`) |
| `language/multiplicity@1.0.0/entries/tier-exact/` | Tier 1 exact entries (12: multiset, multiset_monad, fta_bijection, representation_ring, dim_spin_j, fock_space, k0_representation_ring, groz_gp_completion, semimodule_monad, giry_monad, provenance_semiring, peter_weyl) |
| `language/multiplicity@1.0.0/entries/tier-structural-count/` | Tier 2 count/structural-correspondence entries (5: microcanonical_omega, entropy_boltzmann, kirchhoff_tau, effective_resistance, gutzwiller_trace) |
| `language/multiplicity@1.0.0/entries/tier-conditional/` | Tier 3 conditional/illustrative entries (3: hilbert_polya, gue_pair_correlation, zeeman_illustration) |
| `language/multiplicity@1.0.0/entries/position/` | Position note (1: multiplicity_as_ontology) |
| | **Total: 21 glossary entries + 4 tier READMEs** |
| `library/multiplicity.av` | Component manifest |
| `library/multiplicity-matrix-vector-dynamics.av` | Library component `.av` for the dynamics contract |
| `library/manifest.json` | Library manifest |
| `scripts/audit.sh` | Fail-closed repository audit |
| `scripts/s5-markdown-hook.py` | S5 tensor-header and cone-check verifier |
| `typewriter/` | Deterministic contract renderer |
| `attestations/` | Signed attestation chain |
| `keys/ml-dsa-87-public.pem` | ML-DSA-87 public key |
| `.github/workflows/verify-test.yml` | CI verification workflow |
| `.githooks/` | Pre-commit and pre-push quality gates |
| `install-hooks.sh` | Installs hooks via `core.hooksPath` |
| `run-tests.sh`, `run_tests.py` | Local and CI verification harness |
| `reports/` | Latest verification telemetry |

## Acceptance Criteria (from the integration contract)

1. Every Tier 1 entry has a definition and, if a theorem, an `\\exactaxioms` declaration checked against the recomputed axiom cone (S5.2 pattern); the forbidden set applies only to `\\noaxioms` entries — no Tier 1 entry claims `\\noaxioms`.
2. Every Tier 2 entry is typed as `count` or `structural_correspondence`, not `M : X → ℕ`.
3. Every Tier 3 entry is annotated conditional/illustrative and generates no theorem obligation.
4. "multiplicity as ontology" is a position note — not an axiom, not a theorem.
5. `K₀` and Grothendieck group completion are separate entries.
6. Sources are primary literature, versioned in the glossary anchor.
7. The glossary carries `@1.0.0` and its axiom set is declared and hashed.

## Build

```bash
# Install repository Git hooks
./install-hooks.sh

# Run the full verification harness (audit + S5 header check + typewriter tests)
./run-tests.sh

# Run the fail-closed audit directly
bash scripts/audit.sh

# Render contracts from the typewriter
python3 typewriter/render.py typewriter/typewriter.av .
```

All source Markdown contracts carry an S5 tensor header
(`<!-- s5-tensor: lambda=... irreducible=true transmission=... -->`) verified by
`scripts/s5-markdown-hook.py`.
