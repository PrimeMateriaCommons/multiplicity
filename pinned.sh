#!/usr/bin/env bash
# pinned.sh — deterministic, pinned toolchain environment for the multiplicity .av module.
#
# Purpose: make `make all` reproducible across machines and CI runs by fixing
# the variables that drift between environments and silently change digests:
#   LC_ALL=C             — collation/byte ordering for sort/uniq/grep
#   SOURCE_DATE_EPOCH=0  — filesystem/archive mtimes for reproducible builds
#   PYTHONHASHSEED=0     — deterministic Python dict/string iteration order
#
# Usage:
#   source pinned.sh            # in the current shell (recommended)
#   env -i PATH="$PATH" $(cat pinned-env)  # hermetic
#
# Hash-neutral: this file is never hashed by audit.sh or any contract bind.
# It only shapes the runtime in which hash-producing tools operate.

set -euo pipefail

export LC_ALL=C
export SOURCE_DATE_EPOCH=0
export PYTHONHASHSEED=0

echo "pinned: LC_ALL=$LC_ALL SOURCE_DATE_EPOCH=$SOURCE_DATE_EPOCH PYTHONHASHSEED=$PYTHONHASHSEED"
