#!/usr/bin/env bash
# Reproduce the full LexLean + PrismPm + PDF pipeline for the Yang-Mills PSSM
# documents. Every input and published output remains inside the
# yang-mills/lexlean folder. Transient tool caches may live outside it.
set -euo pipefail

LEXLEAN_BIN="${LEXLEAN_BIN:-lexlean}"
TECTONIC_BIN="${TECTONIC_BIN:-tools/tectonic}"
TECTONIC_CACHE="${TECTONIC_CACHE:-/tmp/opencode/tectonic-cache}"
PRISMPM_BIN="${PRISMPM_BIN:-prismpm}"

cd "$(dirname "$0")"

# PrismPm hashes every executable on PATH. Several setuid binaries in /usr/bin
# are execute-only on this host, so build a readable symlink farm from the
# original PATH. It lives in the ignored LexLean build root and is recreated on
# every run; no published output leaves this folder.
SOURCE_PATH="$PATH"
TOOL_PATH="$PWD/.lexlean/toolpath"

make_tool_path() {
  rm -rf "$TOOL_PATH"
  python3 - "$TOOL_PATH" "$SOURCE_PATH" <<'PY'
import os, stat, sys
root, path = sys.argv[1], sys.argv[2]
os.makedirs(root, exist_ok=True)
seen = set()
for directory in path.split(os.pathsep):
    try:
        names = sorted(os.listdir(directory))
    except OSError:
        continue
    for name in names:
        if name in seen:
            continue
        candidate = os.path.join(directory, name)
        try:
            info = os.stat(candidate)  # follow aliases, as PrismPm canonicalizes them
            if not stat.S_ISREG(info.st_mode) or not (info.st_mode & 0o111):
                continue
            with open(candidate, "rb") as handle:
                handle.read(1)
        except OSError:
            continue
        try:
            os.symlink(candidate, os.path.join(root, name))
        except FileExistsError:
            pass
        seen.add(name)
print(f"  prepared {len(seen)} readable tool links")
PY
}

run_prismpm() {
  env PATH="$TOOL_PATH" "$PRISMPM_BIN" "$@"
}

echo "[1/7] Derive LexLean sources from the two .tex documents"
python3 scripts/prepare_sources.py

echo "[2/7] LexLean clean/lock/check/build/verify"
"$LEXLEAN_BIN" clean
"$LEXLEAN_BIN" lock
"$LEXLEAN_BIN" check
"$LEXLEAN_BIN" build
"$LEXLEAN_BIN" verify

echo "[3/7] Publish canonical LexLean artifacts"
BUILD_DIR="$(find .lexlean/build -mindepth 1 -maxdepth 1 -type d | sort | tail -1)"
VERIFIED_DIR="$(find .lexlean/verified -mindepth 1 -maxdepth 1 -type d | sort | tail -1)"

rm -rf generated
mkdir -p generated
cp "$BUILD_DIR"/modules/YangMills/*.tex generated/
cp "$BUILD_DIR"/modules/YangMills/*.lean generated/
cp "$BUILD_DIR"/manifest.json generated/build-manifest.json
cp "$VERIFIED_DIR"/attestation.json generated/attestation.json

echo "[4/7] PrismPm lock/check/build"
make_tool_path
PRISMPM_LOCK_OUTPUT="$(run_prismpm --project . lock --check)"
printf '%s\n' "$PRISMPM_LOCK_OUTPUT"
PRISMPM_LOCK_DIGEST="$(printf '%s\n' "$PRISMPM_LOCK_OUTPUT" \
  | sed -n 's/^  lock digest: .* -> \(sha256:[0-9a-f]*\)$/\1/p')"
PRISMPM_CHECK_OUTPUT="$(run_prismpm --project . check)"
printf '%s\n' "$PRISMPM_CHECK_OUTPUT"
PRISMPM_SEMANTIC_ID="$(printf '%s\n' "$PRISMPM_CHECK_OUTPUT" \
  | sed -n 's/^check passed (semantic ID: \([^)]*\)).*/\1/p')"
PRISMPM_BUILD_OUTPUT="$(run_prismpm --project . build)"
printf '%s\n' "$PRISMPM_BUILD_OUTPUT"
PRISMPM_BUILD_ID="$(printf '%s\n' "$PRISMPM_BUILD_OUTPUT" \
  | sed -n 's/^build published: //p')"

if [[ -z "$PRISMPM_LOCK_DIGEST" || -z "$PRISMPM_SEMANTIC_ID" || -z "$PRISMPM_BUILD_ID" ]]; then
  echo "could not parse PrismPm lock/check/build identifiers" >&2
  exit 1
fi
if [[ ! -d ".prism/build/$PRISMPM_BUILD_ID" ]]; then
  echo "PrismPm build directory is missing: .prism/build/$PRISMPM_BUILD_ID" >&2
  exit 1
fi

echo "[5/7] Publish PrismPm artifacts"
cp ".prism/build/$PRISMPM_BUILD_ID/manifest.json" generated/prismpm-build-manifest.json
cp ".prism/build/$PRISMPM_BUILD_ID/model.prism.json" generated/model.prism.json
python3 - "$PRISMPM_BUILD_ID" "$PRISMPM_SEMANTIC_ID" "$PRISMPM_LOCK_DIGEST" <<'PY'
import json, sys
build_id, semantic_id, lock_digest = sys.argv[1:]
lock = json.load(open("prismpm.lock", encoding="utf-8"))
value = {
    "schema": "yang-mills/prismpm-build/1",
    "prismpm_version": "0.5.0",
    "semantic_id": semantic_id,
    "build_id": build_id,
    "sdk_image": lock["sdk_image"],
    "standards_lock": lock["standards_lock"],
    "sdk_lock_digest": lock_digest,
    "verification": "not-applicable: canonical PrismPM stdlib execution corpus is not part of this plan/ADR model",
}
with open("generated/prismpm-build.json", "w", encoding="utf-8") as handle:
    json.dump(value, handle, indent=2, sort_keys=True)
    handle.write("\n")
PY

echo "[6/7] Typeset PDFs with Tectonic"
rm -rf pdf
mkdir -p pdf
export XDG_CACHE_HOME="$TECTONIC_CACHE"
PDF_INPUTS=(
  generated/Adr.tex
  generated/Governance.tex
  generated/Main.tex
  generated/Plan.tex
  ../Yang-Mills-Production-Implementation-Plan.tex
  ../ADR-001-Production-Grade-Spectral-Surrogate-Implementation.tex
)
for tex in "${PDF_INPUTS[@]}"; do
  echo "  typesetting $tex"
  "$TECTONIC_BIN" --untrusted -o pdf "$tex"
done

echo "[7/7] Done: LexLean, PrismPm, PDF and manifest artifacts are ready"
