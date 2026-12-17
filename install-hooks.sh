#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

if [[ ! -d .git ]]; then
    git init -b main
fi

chmod +x .githooks/*
git config core.hooksPath .githooks

echo "Git hooks installed successfully: core.hooksPath -> .githooks"
