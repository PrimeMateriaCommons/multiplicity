# Makefile — deterministic build-orchestrator for the multiplicity .av module.
#
# `make all` runs the pinned toolchain (pinned.sh) then the fail-closed audit
# plus the two Python test scripts. It is meaningful only on a tip that audits
# green — CI (audit-ci.yml) enforces that before this target is reachable.
#
# Targets:
#   all        — pinned shell + audit.sh + test-verdict-schema.py + test-mcp-parity.py
#   audit      — fail-closed repository audit (manifest source_hash binds, attestations, library components)
#   test       — verdict schema + MCP parity Python tests
#   pinned     — print the pinned environment (LC_ALL, SOURCE_DATE_EPOCH, PYTHONHASHSEED)
#   clean      — no-op (this module produces no build artifacts; receipts live in reports/)
#
# All targets are .PHONY; nothing is compiled, so there are no incremental
# outputs to track. This is a verification orchestrator, not a compiler.

SHELL := /usr/bin/env bash
.PHONY: all audit test pinned clean

all: pinned audit test

pinned:
	@source pinned.sh >/dev/null 2>&1 || bash pinned.sh

audit:
	bash scripts/audit.sh

test:
	python3 scripts/test-verdict-schema.py
	python3 scripts/test-mcp-parity.py

clean:
	@echo "nothing to clean: multiplicity module produces no build artifacts"
