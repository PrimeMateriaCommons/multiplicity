# LexLean and PrismPm compilation of the Yang–Mills PSSM documents

LexLean 0.4.x is a compiler for the closed `.lex.tex` language; it rejects
ordinary hand-written LaTeX (`\documentclass`, `\usepackage`, free prose). The
two handwritten documents in the parent folder are therefore compiled in two
stages, and PrismPm then compiles the authored model project in a third stage.

1. `scripts/prepare_sources.py` parses the `.tex` files and derives four
   `.lex.tex` semantic modules (`Governance`, `Plan`, `Adr`, `Main`). The
   extracted inventory is: plan v1.0.0, ADR status `Accepted`, 7 epistemic
   boundaries, 8 phases, 11 quality gates, 12 ADR decisions, 4 considered
   options. `compileManifest` totals 38. Names of phases, gates, decisions and
   options are derived from the LaTeX tables. The script also emits the exact
   `prism.arch`, `prism.qual` and `prism.sec` facet glossaries needed for facet
   closure.
2. LexLean `clean → lock → check → build → verify` compiles those modules into
   canonical LaTeX, prose-free Lean 4, source maps, coverage records, a
   content-addressed build manifest and a verification attestation.
3. PrismPm `lock --check → check → build` compiles the authored `.lex.tex`
   sources plus `prismpm.toml` and `prismpm.lock`, using the LexLean snapshot
   produced inside the PrismPm build tree. It publishes a model document and a
   PrismPm build manifest. `prismpm verify` is deliberately not used; see
   [Verification scope](#verification-scope).
4. Tectonic typesets the four canonical `.tex` files and the two original
   documents into PDFs. Overfull/underfull box warnings are cosmetic; there are
   no LaTeX errors.

## Results (this run)

### LexLean

- Compiler: `lexlean 0.4.3`, project language 1.1,
  `leanprover/lean4:v4.32.2`
- `checked 4 modules`, `built 4 modules`, `verified 4 modules`
- Compiler semantics ID: `876ec96a91759185940a517c766fac87838b9fda0eb1e75ec891b94e7df15bd0`
- Source ID: `e3a0ce690ef5a55b8d6664882faff9c1d49e16822f9420d547d295ce33bd0e15`
- Semantic ID: `01f590c3df3b84ae5377543e4e197129e5dc7c0ce2e39bff030e4917971a76e3`
- Build ID: `1b6226163d797eb591a3de54f4870d5d62db6a2119e1211a2db4ef6e1b5b995e`
- Attestation ID: `3272a69e6a7a7f741b50bcb1b8b7892615b9b887cf7c89861cc04bf60787fc42`

### PrismPm

- Version: `prismpm 0.5.0`
- Static check: `check passed (semantic ID: 01f590c3df3b84ae5377543e4e197129e5dc7c0ce2e39bff030e4917971a76e3)`
- Build ID: `194a8ba207fdf487b0e9d0aeb372f7c37f2e422731b8642433fe4a9fc7f10b22`
- Source ID: `e3a0ce690ef5a55b8d6664882faff9c1d49e16822f9420d547d295ce33bd0e15`
- Semantic ID: `01f590c3df3b84ae5377543e4e197129e5dc7c0ce2e39bff030e4917971a76e3`
- Snapshot ID: `29ae9e80c0a7b9fed166f9f48bb640b05f2a5f2da27bd6defb026d803fbdf113`
- SDK lock schema: `prismpm/sdk-lock/3`
- SDK image:
  `ghcr.io/uor-foundation/prismpm-sdk-candidate@sha256:cd3b47d7a370c4a26b8285f5e9c3bb15e639973c55505c3809ddbe55352fea58`
- Standards lock:
  `sha256:54448d21cb1ed3a4af826aa44991e9839b51d97b8975a5b125927c78af922b46`
- Lock digest:
  `sha256:f34a6f17a424bcac9dd80b7ae49223d32aa398d7a5f4d1f2262c326fc83c92a1`
- Facet packages: `prism.arch` 1.0.0, `prism.qual` 1.0.0, `prism.sec` 1.0.0.
  The exact lexicons are vendored under `language/` and registered in
  `lexlean.toml`.
- Module prefix remains `YangMills` by design. Changing it to `PrismPM` would
  collide with the separate PrismPm standard-library namespace and is not
  required for compilation.

### PDFs

- PDF engine: `Tectonic 0.17.0` (`tools/tectonic`)

### Published copies

- `generated/*.tex`, `generated/*.lean`,
  `generated/build-manifest.json`, `generated/attestation.json`
- `generated/prismpm-build-manifest.json`, `generated/model.prism.json`,
  `generated/prismpm-build.json`
- `pdf/Adr.pdf`, `pdf/Governance.pdf`, `pdf/Main.pdf`, `pdf/Plan.pdf`
- `pdf/Yang-Mills-Production-Implementation-Plan.pdf`
- `pdf/ADR-001-Production-Grade-Spectral-Surrogate-Implementation.pdf`

## Reproduce

```bash
./build.sh
```

`build.sh` defaults to `LEXLEAN_BIN=lexlean`, `PRISMPM_BIN=prismpm`,
`TECTONIC_BIN=tools/tectonic` and
`TECTONIC_CACHE=/tmp/opencode/tectonic-cache`; all can be overridden. The
Tectonic cache is transient and kept outside the production folder; all
published artifacts stay inside `yang-mills/lexlean`.

Before invoking PrismPm, `build.sh` creates `.lexlean/toolpath`, a symlink farm
of readable executables from the inherited `PATH`. This is needed because
PrismPm inventories every executable on `PATH`, and this host has unreadable
setuid binaries such as `/usr/bin/sudo`. The shim is inside the ignored build
root and is recreated on every run. `prismpm build --locked` is not used because
that flag is reserved for tagged product releases requiring `-t` (PP1001); the
ordinary `prismpm build` path uses the committed `prismpm.lock`.

## Verification scope

LexLean `verify` succeeds and publishes the attestation listed above. PrismPm
`check` and `build` also succeed. PrismPm `verify` is **not** part of this
pipeline: it is a PrismPm-standard-library verifier that requires canonical
`PrismPM.Foundation.*` / `PrismPM.Production.*` declarations and a fixed
execution corpus. Running it against this plan/ADR model fails with `PP5003:
LexLean snapshot contains no Prism declarations`. That diagnostic means the
verifier does not apply to this model; it is not a claim that any mathematical
axiom, mass gap, four-dimensional Yang–Mills theory, or continuum limit was
verified.

The source-document boundaries are preserved: conjectures, heuristics and
toy-model limitations remain labelled as such in the ADR and plan, and no
mass-gap claim was introduced.

## Source changes

The original `Yang-Mills-Production-Implementation-Plan.tex` was corrected from
`label=\square` to `label=\(\square\)` to remove the only LaTeX error. The
source document `Yang-Mills Toy Model Revision Plan.txt` was not modified.
