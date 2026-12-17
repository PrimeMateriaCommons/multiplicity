#!/usr/bin/env python3
"""Run the multiplicity.av acceptance gates and write CI telemetry reports."""

from __future__ import annotations

import json
import os
import subprocess
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
REPORTS_DIR = BASE_DIR / "reports"
LOGS_DIR = REPORTS_DIR / "logs"

CHECKS = [
    (
        "AUDIT",
        "Fail-closed repository audit",
        "bash scripts/audit.sh",
    ),
    (
        "S5",
        "S5 tensor-header and cone-check verification",
        "python3 scripts/s5-markdown-hook.py",
    ),
    (
        "TYPEWRITER",
        "Typewriter deterministic rendering tests",
        "python3 -m pytest typewriter/tests/test_typewriter.py -q",
    ),
]


def run_check(cmd: str) -> dict:
    env = os.environ.copy()
    home = os.path.expanduser("~")
    env["PATH"] = f"{home}/.local/bin:/usr/local/bin:/usr/bin:/bin:" + env.get("PATH", "")
    t0 = time.perf_counter()
    try:
        proc = subprocess.run(
            cmd,
            shell=True,
            cwd=BASE_DIR,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            env=env,
            timeout=120,
        )
        exit_code = proc.returncode
        stdout = proc.stdout
        stderr = proc.stderr
        timed_out = False
    except subprocess.TimeoutExpired as exc:
        exit_code = 124
        stdout = exc.stdout or ""
        stderr = exc.stderr or "Command timed out after 120s"
        timed_out = True
    duration_ms = round((time.perf_counter() - t0) * 1000, 2)
    return {
        "cmd": cmd,
        "exit_code": exit_code,
        "stdout": stdout,
        "stderr": stderr,
        "duration_ms": duration_ms,
        "timed_out": timed_out,
    }


def markdown_report(data: dict) -> str:
    lines = [
        "# multiplicity.av Verification Report",
        "",
        f"- **Timestamp:** `{data['timestamp']}`",
        f"- **Final Verdict:** **{data['final_verdict']}**",
        f"- **Total Duration:** `{data['total_duration_ms']:.2f} ms`",
        "",
        "| Check | Name | Status | Duration | Summary |",
        "|---|---|---|---|---|",
    ]
    for check in data["checks"]:
        summary = check["summary"].replace("\n", " ")[:160]
        lines.append(
            f"| `{check['id']}` | {check['name']} | **{check['status']}** | "
            f"{check['duration_ms']:.2f} ms | {summary} |"
        )
    lines.extend(["", "## Diagnostics", ""])
    for check in data["checks"]:
        lines.extend(
            [
                f"### {check['id']}: {check['name']}",
                f"- **Command:** `{check['cmd']}`",
                f"- **Exit code:** `{check['exit_code']}`",
                "```text",
                (check["stdout"] + ("\n" + check["stderr"] if check["stderr"] else "")).strip()
                or "(no output)",
                "```",
                "",
            ]
        )
    return "\n".join(lines)


def main() -> int:
    start = time.perf_counter()
    timestamp = datetime.now(timezone.utc).isoformat()
    REPORTS_DIR.mkdir(parents=True, exist_ok=True)
    LOGS_DIR.mkdir(parents=True, exist_ok=True)

    checks = []
    all_passed = True
    for check_id, name, cmd in CHECKS:
        print(f"==> {check_id}: {name}")
        result = run_check(cmd)
        passed = result["exit_code"] == 0
        if not passed:
            all_passed = False
        summary = (
            result["stdout"].strip().splitlines()[-1]
            if result["stdout"].strip()
            else (result["stderr"].strip().splitlines()[-1] if result["stderr"].strip() else "no output")
        )
        entry = {
            "id": check_id,
            "name": name,
            "cmd": cmd,
            "status": "PASSED" if passed else "FAILED",
            "exit_code": result["exit_code"],
            "duration_ms": result["duration_ms"],
            "summary": summary,
            "stdout": result["stdout"],
            "stderr": result["stderr"],
        }
        checks.append(entry)
        log_path = LOGS_DIR / f"{check_id.lower()}.log"
        log_path.write_text(
            f"=== {check_id}: {name} ===\n"
            f"Command: {cmd}\n"
            f"Exit Code: {result['exit_code']}\n"
            f"Duration: {result['duration_ms']} ms\n\n"
            f"--- STDOUT ---\n{result['stdout']}\n"
            f"--- STDERR ---\n{result['stderr']}\n",
            encoding="utf-8",
        )
        if not passed:
            print(result["stdout"], end="")
            print(result["stderr"], end="", file=sys.stderr)
            continue
        print(f"    {entry['status']}: {summary}")

    total_duration_ms = round((time.perf_counter() - start) * 1000, 2)
    report = {
        "timestamp": timestamp,
        "final_verdict": "PASSED" if all_passed else "FAILED",
        "total_duration_ms": total_duration_ms,
        "checks": checks,
    }
    (REPORTS_DIR / "test_report_latest.json").write_text(
        json.dumps(report, indent=2) + "\n", encoding="utf-8"
    )
    (REPORTS_DIR / "TEST_REPORT_LATEST.md").write_text(
        markdown_report(report), encoding="utf-8"
    )
    print(f"Final Verdict: {report['final_verdict']}")
    return 0 if all_passed else 1


if __name__ == "__main__":
    sys.exit(main())
