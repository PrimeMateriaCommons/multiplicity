#!/usr/bin/env python3
"""Check that the generated LexLean sibling rewrite is complete and coherent.

This is the repo-side acceptance check. It does not replace
``lexlean check``/``lexlean verify``; it verifies that what those commands see is
actually the generated shadow of every in-scope Lean source.
"""
from __future__ import annotations

import hashlib
import re
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from lexlean_rewrite import (  # noqa: E402
    EXCLUDED_DIRS,
    TITLE,
    analyze,
    module_name,
)

COUNT_DEF_RE = re.compile(
    r"^definition\{name: (count[A-Z][A-Za-z]*), parameters: \[\], result: Nat, body: (\d+)\}$",
    re.MULTILINE,
)
COUNT_FIELDS = {
    "countDeclarationCount": "declared",
    "countTheoremCount": "theorems",
    "countDefinitionCount": "definitions",
    "countAxiomCount": "axioms",
    "countStructureCount": "structures",
    "countInductiveCount": "inductives",
    "countOtherCount": "other",
    "countImportCount": "imports",
    "countSorryCount": "sorries",
    "countSourceBytes": "bytes",
    "countSourceLines": "lines",
}


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    problems: list[str] = []

    sources = sorted(
        p for p in root.rglob("*.lean")
        if not any(part in EXCLUDED_DIRS for part in p.relative_to(root).parts)
        and not p.name.endswith(".generated.lean")
        and not p.name.startswith(".")
    )

    assigned = [(source, module_name(source, root)) for source in sources]
    groups: dict[str, list[int]] = {}
    for index, (_, name) in enumerate(assigned):
        groups.setdefault(name.lower(), []).append(index)
    for indices in groups.values():
        if len(indices) > 1:
            for index in indices:
                source, name = assigned[index]
                suffix = hashlib.sha1(str(source.relative_to(root)).encode()).hexdigest()[:8]
                assigned[index] = (source, name + "_" + suffix)

    expected_entries: set[str] = set()
    seen_names: set[str] = set()
    for source, name in assigned:
        rel = source.relative_to(root)
        if name in seen_names:
            problems.append(f"duplicate module name: {name}")
        seen_names.add(name)
        sibling = source.with_suffix(".lex.tex")
        if not sibling.is_file():
            problems.append(f"missing sibling: {rel}")
            continue

        declared_line = sibling.read_text(encoding="utf-8").splitlines()[0]
        if declared_line != f"\\begin{{lexlean}}{{{name}}}":
            problems.append(
                f"module name mismatch: {sibling.relative_to(root)} declares "
                f"{declared_line!r}, expected {name!r}"
            )

        info = analyze(source.read_text(encoding="utf-8", errors="replace"))
        body = sibling.read_text(encoding="utf-8")
        if f"\\title{{{TITLE}}}" not in body:
            problems.append(f"missing title: {sibling.relative_to(root)}")

        found = {key: int(value) for key, value in COUNT_DEF_RE.findall(body)}
        for constant, field in COUNT_FIELDS.items():
            if constant not in found:
                problems.append(f"missing {constant}: {sibling.relative_to(root)}")
            elif found[constant] != info[field]:
                problems.append(
                    f"{constant} mismatch: {sibling.relative_to(root)} has "
                    f"{found[constant]}, source has {info[field]}"
                )

        digest_nat = int(info["sha256"][:8], 16)
        if found.get("countDigestPrefix") != digest_nat:
            problems.append(f"digest not bound: {sibling.relative_to(root)}")

        sorry_free = info["sorries"] == 0 and info["axioms"] == 0
        invariant = (
            "proved_sources_have_no_axioms_or_sorries"
            if sorry_free
            else "unproved_declarations_are_declared"
        )
        expected_flag = "true" if sorry_free else "false"
        if invariant not in body:
            problems.append(f"missing invariant {invariant}: {sibling.relative_to(root)}")
        if f"statement: ((noUnprovedDeclarations) = {expected_flag})" not in body:
            problems.append(f"wrong invariant flag: {sibling.relative_to(root)}")

        mirror_rel = (Path("src") / Path(*name.split(".")).with_suffix(".lex.tex")).as_posix()
        expected_entries.add(mirror_rel)
        mirror = root / mirror_rel
        if not mirror.is_file():
            problems.append(f"missing mirror: {mirror_rel}")
        elif mirror.read_bytes() != sibling.read_bytes():
            problems.append(f"mirror differs from sibling: {mirror_rel}")

    config_path = root / "lexlean.toml"
    try:
        config = tomllib.loads(config_path.read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError) as exc:
        problems.append(f"unreadable lexlean.toml: {exc}")
        config = {}

    if config.get("language") != "1.2":
        problems.append(f"unexpected language: {config.get('language')!r}")
    if config.get("source_roots") != ["src"]:
        problems.append(f"unexpected source roots: {config.get('source_roots')!r}")
    if config.get("lean_toolchain") != "leanprover/lean4:v4.32.2":
        problems.append(f"unexpected lean toolchain: {config.get('lean_toolchain')!r}")
    packages = {item.get("package") for item in config.get("lexicon_source", [])}
    if "lean4.titles" not in packages:
        problems.append("lexicon source lean4.titles is not declared")

    entries = set(config.get("entrypoints", []))
    if entries != expected_entries:
        missing = sorted(expected_entries - entries)
        extra = sorted(entries - expected_entries)
        if missing:
            problems.append(f"{len(missing)} expected entrypoint(s) missing, first: {missing[0]}")
        if extra:
            problems.append(f"{len(extra)} unexpected entrypoint(s), first: {extra[0]}")
    for entry in sorted(entries):
        if not (root / entry).is_file():
            problems.append(f"entrypoint does not exist: {entry}")

    src_dir = root / "src"
    actual_mirrors = {
        p.relative_to(root).as_posix()
        for p in src_dir.rglob("*.lex.tex")
    } if src_dir.is_dir() else set()
    stale = sorted(actual_mirrors - expected_entries)
    if stale:
        problems.append(f"{len(stale)} stale mirror(s), first: {stale[0]}")

    try:
        lock = tomllib.loads((root / "lexlean.lock").read_text(encoding="utf-8"))
        config_sha = hashlib.sha256(config_path.read_bytes()).hexdigest()
        if lock.get("project_config_sha256") != config_sha:
            problems.append("lexlean.lock does not bind the current lexlean.toml")
        if lock.get("lean_toolchain") != config.get("lean_toolchain"):
            problems.append("lexlean.lock does not bind the configured Lean toolchain")
    except (OSError, tomllib.TOMLDecodeError) as exc:
        problems.append(f"unreadable lexlean.lock: {exc}")

    if problems:
        for problem in problems[:50]:
            print("FAIL:", problem)
        print(f"{len(problems)} problem(s) found")
        return 1
    print(
        f"OK: {len(sources)} Lean sources have matching, mirror-backed, "
        f"count-bound LexLean siblings"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
