# multiplicity.av Verification Report

- **Timestamp:** `2026-12-17T13:19:29.353692+00:00`
- **Final Verdict:** **PASSED**
- **Total Duration:** `505.45 ms`

| Check | Name | Status | Duration | Summary |
|---|---|---|---|---|
| `AUDIT` | Fail-closed repository audit | **PASSED** | 109.22 ms | Audit checks passed. |
| `S5` | S5 tensor-header and cone-check verification | **PASSED** | 33.88 ms | [S5.8] PASS: transmission mismatch negative control rejected |
| `TYPEWRITER` | Typewriter deterministic rendering tests | **PASSED** | 361.41 ms | 8 passed in 0.03s |

## Diagnostics

### AUDIT: Fail-closed repository audit
- **Command:** `bash scripts/audit.sh`
- **Exit code:** `0`
```text
Auditing /run/media/multiplic/AGI/prime-forge/apps/multiplicity.av
Verified 1 cone_state attestation record(s) in attestations/.
Verified 1 manifest entries, 1 attestation record(s), 6 library components, language pack multiplicity@1.0.0 (0 binding warnings).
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
[S5.1/S5.2] PASS: 1/1 headers present and recomputed == declared (1/1 files tracked)
[S5.3/S5.4] PASS: adjacency edges=0, ||G||_1 = 0.0000 < 1.0
[S5.5] PASS: non-contractive negative control rejected (||G||_1 = 1.2000 >= 1.0)
[S5.6] PASS: reducible negative control rejected (file_tensor == sum(sub_parts))
[S5.7] PASS: transmission labels validated on all headers
[S5.8] PASS: transmission mismatch negative control rejected
```

### TYPEWRITER: Typewriter deterministic rendering tests
- **Command:** `python3 -m pytest typewriter/tests/test_typewriter.py -q`
- **Exit code:** `0`
```text
........                                                                 [100%]
8 passed in 0.03s
```
