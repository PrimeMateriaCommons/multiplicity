# Prism build report — Invariants

Date: 2026-11-27

## Result

The canonical Prism application compiled and verified successfully from the
model currently on disk.

| Command | Exit | Result |
| :--- | ---: | :--- |
| `npx prism-code@0.11.8 lock --project . --json` | 0 | `lexlean.lock` written; 4 packages |
| `npx prism-code@0.11.8 check --project . --json` | 0 | 2/2 theorems proved; 0 contract violations |
| `npx prism-code@0.11.8 build --project . --json` | 0 | 1/1 vectors passed; holo written |
| `npx prism-code@0.11.8 verify --project . --json` | 0 | identities verified; level `P0` |

No diagnostics were emitted by any of the four commands.

`prismpm` 0.5.0 is installed at `/home/multiplic/.local/bin/prismpm`, but the
native-library path needs an SDK lock and a Docker socket, neither of which is
present. The supported `prism-code` 0.11.8 path performs LexLean checking,
Lean kernel proof, holo construction, and vector replay in-process. `init`
with `prism-code@latest` supplied the canonical template pieces and
`prism.project`.

## Toolchain

- `npx prism-code@0.11.8 --version`: `0.11.8`
- `lexlean --version`: `0.4.3`, language `1.2`, compiler semantics
  `4bd46ef62ba56a77cb3c6453346671a809ccd665fc1f5334e4b1b9dce01f3245`
- `prismpm --version`: `0.5.0`
- Lean pin: `leanprover/lean4:v4.32.2`

The earlier `4.32.1` pin was advanced to `4.32.2` because the current
LexLean/prism-code toolchain requires exactly that version. `lexlean.lock` was
then regenerated through `prism-code lock`, not hand-edited.

## Configuration digests

| File | SHA-256 |
| :--- | :--- |
| `lexlean.toml` | `0e77df02fe3146538b52f16f37b1d7f4d48910fc33d98df268b1c77b92b75780` |
| `lexlean.lock` | `ce4a0e4af071aabe04d2001194685e6e2451029b7d7d3fa7d09c1f258d37e73e` |
| `lean-toolchain` | `2bdc48adfa58d0017e538a0ad117c5d73d35deec879978f909406a80c8037273` |
| `src/App.lex.tex` | `b41f9925c39077d543f7c3f9db969638f727abc70413688cfbd82fa6b6d0845b` |
| `model/ids.toml` | `c63367fe0009af1cf0656736268ad387a2d45599d8cc2e0b738dba07f355d6a9` |
| `CONFORMANCE.md` | `f8a68783221c6493152d4ce1bfa44bf56391309ce0a9c9678b1384a7b0176cf3` |

`lexlean.lock` records:

```text
compiler_semantics = "4b3ed2378d6c43bb32a41d466cf140337e8b1cedc5e1f345aaf3395f488f63a9"
project_config_sha256 = "0e77df02fe3146538b52f16f37b1d7f4d48910fc33d98df268b1c77b92b75780"
lean_toolchain = "leanprover/lean4:v4.32.2"
packages = 4
```

## Check summary

```text
modulesChecked     4
lexiconEntriesBound 20
theoremsDeclared   2
theoremsVerified   2
contractViolations 0
designViolations   0
idsRegistered      1
scenarios          1
spec               template/2
```

## Theorems proved by Lean's kernel

Both theorems were re-proved during `verify` with no axioms:

| Theorem | Status | Axioms |
| :--- | :--- | :--- |
| `Invariants.App.answers_with_the_request` | proved | `[]` |
| `Invariants.App.identity_reflexive` | proved | `[]` |

These are scaffold results about byte identity and natural-number identity. They
do not establish any invariant described in `docs/`.

## Built artifact

| Field | Value |
| :--- | :--- |
| Path | `.prism/build/invariants.holo` |
| Bytes | `107837` |
| Address | `blake3:aa5de6c4d6bb6ca51aa237e7022e9020bd0d4a64a56e36763bc54a4670201d2e` |
| Assurance level | `P0` |
| Identities verified | `true` |
| Vectors passed | `1 / 1` |
| Request / response | `0x68656c6c6f` / `0x68656c6c6f` (`hello` / `hello`) |
| Semantic id | `ae9f3b3428425eddabada7fc86abd9dc54a8145533819cfabebe2873051a5c3e` |
| Kernel label | `blake3:2f254140590074724ca1a8033080e0ae0834a018e06481ad7ccf7de9b80f175a` |
| Library label | `blake3:f5502e3d8e4fd563f8bd352b427883149abd5dca0e6c47002fe686a5ddeae995` |
| LexLean source label | `blake3:4f302c18e02a46b0d015c57bd389a0754b301ec876aa7a637f786c4562274ecb` |
| Sources match snapshot | `true` |

The holo is local and untrusted externally: `P0` means it was built and verified
here. It carries no external signature and no independent signer identity. Do
not describe it as externally attested.

## Scope and provenance notes

- The active entrypoint is `src/App.lex.tex`. The former `Main` and `Probe`
  modules are preserved under `docs/legacy-lexlean/` for provenance only.
- `Foundation.Bytes`, `Foundation.Library.V1.Model`, and
  `Foundation.View.Text.V1.Model` are shared template/model structures, not
  proofs of corpus claims.
- `.lexlean/verified/025c96d7…` and `.prism/build/86cc4d46…` predate this
  build and are not evidence for the current configuration.
- Generated outputs under `.lexlean/` and `.prism/` should be regenerated with
  the commands above rather than hand-edited.
