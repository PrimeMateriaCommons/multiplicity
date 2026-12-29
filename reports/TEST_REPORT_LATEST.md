# multiplicity.av Verification Report

- **Timestamp:** `2026-12-29T20:35:10.075055+00:00`
- **Final Verdict:** **PASSED**
- **Total Duration:** `789.62 ms`

| Check | Name | Status | Duration | Summary |
|---|---|---|---|---|
| `AUDIT` | Fail-closed repository audit | **PASSED** | 123.45 ms | Audit checks passed. |
| `S5` | S5 tensor-header and cone-check verification | **PASSED** | 41.98 ms | [S5.8] PASS: transmission mismatch negative control rejected |
| `TYPEWRITER` | Typewriter deterministic rendering tests | **PASSED** | 622.68 ms | 8 passed in 0.04s |

## Diagnostics

### AUDIT: Fail-closed repository audit
- **Command:** `bash scripts/audit.sh`
- **Exit code:** `0`
```text
Auditing /run/media/multiplic/AGI2/07_projects/05_systems/archi-vectors/apps/architectural-vectors/multiplicity
Verified 1 cone_state attestation record(s) in attestations/.
Verified 2 manifest entries, 1 attestation record(s), 7 library components, language pack multiplicity@1.0.0 (0 binding warnings).
VERDICT SCHEMA PASS: 6 valid + 9 fail-closed rejections verified.
  - closed: produced_by=fixture
  - closed_negation: produced_by=fixture
  - open_under_budget: produced_by=fixture
  - unattempted: produced_by=fixture
MCP mode: wrapper of av check (surface parity verified; content parity tautological).
Coverage: 4/6 cone_states covered; invalid_object and unreachable deferred.
Scope: verifies MCP wrapper serialization on fixture inputs; kernel verdict correctness is verified at the source.
Fixture parity: 4/4. Real-tool parity: skipped (av-sdk binary not built).
PARITY PASS: 4/4 outcome classes verified (surface + conditional schema).
Audit checks passed.
```

### S5: S5 tensor-header and cone-check verification
- **Command:** `python3 scripts/s5-markdown-hook.py`
- **Exit code:** `0`
```text
[S5.1/S5.2] PASS: 1/1 headers present and recomputed == declared (1/2 files tracked)
[S5.3/S5.4] PASS: adjacency edges=0, ||G||_1 = 0.0000 < 1.0
[S5.5] PASS: non-contractive negative control rejected (||G||_1 = 1.2000 >= 1.0)
[S5.6] PASS: reducible negative control rejected (file_tensor == sum(sub_parts))
[S5.7] PASS: transmission labels validated on all headers
[S5.8] PASS: transmission mismatch negative control rejected

[S5.1] NOTE: 1/2 files have tensor headers; 1 not yet tracked
```

### TYPEWRITER: Typewriter deterministic rendering tests
- **Command:** `python3 -m pytest typewriter/tests/test_typewriter.py -q`
- **Exit code:** `0`
```text
........                                                                 [100%]
8 passed in 0.04s
```
