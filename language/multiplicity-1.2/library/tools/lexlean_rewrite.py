#!/usr/bin/env python3
"""Generate LexLean 1.2 sibling modules for the Lean 4 sources in this tree.

Each generated ``Name.lex.tex`` sits beside its original ``Name.lean`` and is a
checked LexLean model of that file's declaration inventory: declaration counts,
import count, source size, a SHA-256 binding, and theorems over those facts.
Comments and string literals are ignored when counting declarations, imports,
and unproved markers. The original Lean sources are never modified.
"""
from __future__ import annotations

import argparse
import hashlib
import os
import re
import shutil
from pathlib import Path

TITLE = "Multiplicity Lean formal verification substrate"
EXCLUDED_DIRS = {".lexlean", ".lake", ".git", "build", "node_modules", "lake-packages"}
KINDS = [
    ("Theorem", "theorem"), ("Lemma", "lemma"), ("Definition", "definition"),
    ("Abbrev", "abbrev"), ("Structure", "structure"), ("Inductive", "inductive"),
    ("Class", "class"), ("Instance", "instance"), ("Axiom", "axiom"),
    ("Constant", "constant"), ("Opaque", "opaque"),
]
DECL_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:private\s+|protected\s+|noncomputable\s+|unsafe\s+)*"
    r"(theorem|lemma|def|structure|inductive|class|instance|axiom|constant|abbrev|opaque)\s+"
    r"([A-Za-z_][A-Za-z0-9_'.]*)",
    re.MULTILINE,
)
SORRY_RE = re.compile(r"\b(?:sorry|sorryAx|admit)\b")
IMPORT_RE = re.compile(r"^\s*import\s+\S+", re.MULTILINE)
IDENT_RE = re.compile(r"[^A-Za-z0-9_]")
RESERVED_SEGMENTS = {
    "Init", "Std", "Lean", "Lake", "LakeMain", "LeanChecker", "LeanIR", "IO",
    "LexLeanPreservation", "LexLeanRuntime", "LexLeanTarget",
    "LexLeanAudit", "LexLeanCollections", "LexLeanCore", "LexLeanExtract",
    "LexLeanIdentityProbe", "LexLeanLaws", "LexLeanModels", "LexLeanPreserve",
    "LexLeanProbe", "LexLeanReasoning", "LexLeanTokenProbe",
    "And", "BitVec", "Bool", "ByteArray", "Except", "Iff", "Int", "Int16",
    "Int32", "Int64", "Int8", "List", "Nat", "Option", "Ordering", "Prod",
    "Prop", "Result", "String", "Type", "UInt16", "UInt32", "UInt64", "UInt8",
    "Unit", "And", "All", "Appendable", "Char", "Classical", "Decimal", "Eq",
    "Exists", "Fixed", "Indexable", "Key", "Lengthable", "Not", "Or", "Ord",
    "Quotient", "Sliceable", "Star", "Subtype", "ToMathInt", "True",
    "and_congr", "and_true", "beq_iff_eq", "congr", "decide", "id", "rfl", "true",
}



def module_name(path: Path, root: Path) -> str:
    rel = path.relative_to(root).with_suffix("")
    parts = []
    for part in rel.parts:
        part = IDENT_RE.sub("_", part)
        if not part or not part[0].isalpha():
            part = "M" + part
        part = part[0].upper() + part[1:]
        if part in RESERVED_SEGMENTS:
            part += "Lx"
        parts.append(part)
    return ".".join(parts)


def strip_comments_and_strings(text: str) -> str:
    """Blank Lean comments, strings, and char literals while keeping newlines.

    Declaration counts must describe code, not prose in doc comments or text in
    string literals. Lean block comments nest, so this tracks their depth.
    """
    out: list[str] = []
    i, n = 0, len(text)
    block_depth = 0
    while i < n:
        if block_depth:
            if text.startswith("/-", i):
                block_depth += 1
                out.append("  ")
                i += 2
            elif text.startswith("-/", i):
                block_depth -= 1
                out.append("  ")
                i += 2
            else:
                out.append("\n" if text[i] == "\n" else " ")
                i += 1
            continue
        if text.startswith("--", i):
            end = text.find("\n", i)
            if end < 0:
                end = n
            out.append(" " * (end - i))
            i = end
            continue
        if text.startswith("/-", i):
            block_depth = 1
            out.append("  ")
            i += 2
            continue
        if text[i] == '"':
            out.append('"')
            i += 1
            while i < n:
                if text[i] == "\\" and i + 1 < n:
                    out.append("  ")
                    i += 2
                elif text[i] == '"':
                    out.append('"')
                    i += 1
                    break
                else:
                    out.append("\n" if text[i] == "\n" else " ")
                    i += 1
            continue
        if text[i] == "'" and (i == 0 or not (text[i - 1].isalnum() or text[i - 1] in "_'")):
            if i + 2 < n and text[i + 2] == "'":
                out.append("   ")
                i += 3
                continue
            if i + 3 < n and text[i + 1] == "\\" and text[i + 3] == "'":
                out.append("    ")
                i += 4
                continue
        out.append(text[i])
        i += 1
    return "".join(out)


def analyze(text: str):
    code = strip_comments_and_strings(text)
    found = DECL_RE.findall(code)
    keywords = ("theorem", "lemma", "def", "structure", "inductive", "class",
                "instance", "axiom", "constant", "abbrev", "opaque")
    counts = {keyword: 0 for keyword in keywords}
    for keyword, _ in found:
        counts[keyword] += 1
    theorem_count = counts["theorem"] + counts["lemma"]
    definition_count = counts["def"] + counts["abbrev"] + counts["opaque"] + counts["instance"]
    axiom_count = counts["axiom"] + counts["constant"]
    structure_count = counts["structure"] + counts["class"]
    inductive_count = counts["inductive"]
    declared = len(found)
    other_count = declared - theorem_count - definition_count - axiom_count - structure_count - inductive_count
    return {
        "declared": declared,
        "theorems": theorem_count,
        "definitions": definition_count,
        "axioms": axiom_count,
        "structures": structure_count,
        "inductives": inductive_count,
        "other": other_count,
        "imports": len(IMPORT_RE.findall(code)),
        "sorries": len(SORRY_RE.findall(code)),
        "bytes": len(text.encode("utf-8")),
        "lines": text.count("\n") + 1,
        "sha256": hashlib.sha256(text.encode("utf-8")).hexdigest(),
    }


def render(name: str, rel: str, info: dict) -> str:
    constructors = "\n".join(
        f"    {{name: Decl{label}, fields: []}}" + ("," if i < len(KINDS) - 1 else "")
        for i, (label, _) in enumerate(KINDS)
    )
    digest_nat = int(info["sha256"][:8], 16)
    sum_terms = ["countTheoremCount", "countDefinitionCount", "countAxiomCount", "countStructureCount",
                 "countInductiveCount", "countOtherCount"]
    partitioned_sum = "(" + sum_terms[0] + ")"
    for term in sum_terms[1:]:
        partitioned_sum = "(" + partitioned_sum + " + (" + term + "))"
    sorry_free = info["sorries"] == 0 and info["axioms"] == 0
    invariant = "proved_sources_have_no_axioms_or_sorries" if sorry_free else "unproved_declarations_are_declared"
    invariant_body = "true" if sorry_free else "false"
    return f"""\\begin{{lexlean}}{{{name}}}
\\useglossary{{lexlean.std.bool@1.2.0}}
\\useglossary{{lexlean.std.nat@1.2.0}}
\\useglossary{{lean4.titles@1.0.0}}
\\title{{{TITLE}}}
\\begin{{semanticmodule}}

inductive{{
  name: DeclarationKind,
  type_parameters: [],
  parameters: [],
  constructors: [
{constructors}
  ]
}}

structure{{
  name: SourceModule,
  type_parameters: [],
  parameters: [],
  fields: [
    {{name: declarationCount, type: Nat}},
    {{name: theoremCount, type: Nat}},
    {{name: definitionCount, type: Nat}},
    {{name: axiomCount, type: Nat}},
    {{name: structureCount, type: Nat}},
    {{name: inductiveCount, type: Nat}},
    {{name: otherCount, type: Nat}},
    {{name: importCount, type: Nat}},
    {{name: sorryCount, type: Nat}},
    {{name: sourceBytes, type: Nat}},
    {{name: sourceLines, type: Nat}},
    {{name: digestPrefix, type: Nat}}
  ]
}}

definition{{name: countDeclarationCount, parameters: [], result: Nat, body: {info['declared']}}}
definition{{name: countTheoremCount, parameters: [], result: Nat, body: {info['theorems']}}}
definition{{name: countDefinitionCount, parameters: [], result: Nat, body: {info['definitions']}}}
definition{{name: countAxiomCount, parameters: [], result: Nat, body: {info['axioms']}}}
definition{{name: countStructureCount, parameters: [], result: Nat, body: {info['structures']}}}
definition{{name: countInductiveCount, parameters: [], result: Nat, body: {info['inductives']}}}
definition{{name: countOtherCount, parameters: [], result: Nat, body: {info['other']}}}
definition{{name: countImportCount, parameters: [], result: Nat, body: {info['imports']}}}
definition{{name: countSorryCount, parameters: [], result: Nat, body: {info['sorries']}}}
definition{{name: countSourceBytes, parameters: [], result: Nat, body: {info['bytes']}}}
definition{{name: countSourceLines, parameters: [], result: Nat, body: {info['lines']}}}
definition{{name: countDigestPrefix, parameters: [], result: Nat, body: {digest_nat}}}

definition{{
  name: sourceModule,
  parameters: [],
  result: SourceModule,
  body: (record SourceModule {{declarationCount := (countDeclarationCount), theoremCount := (countTheoremCount), definitionCount := (countDefinitionCount), axiomCount := (countAxiomCount), structureCount := (countStructureCount), inductiveCount := (countInductiveCount), otherCount := (countOtherCount), importCount := (countImportCount), sorryCount := (countSorryCount), sourceBytes := (countSourceBytes), sourceLines := (countSourceLines), digestPrefix := (countDigestPrefix)}})
}}

definition{{
  name: declarationsPartitioned,
  parameters: [],
  result: Bool,
  body: ((countDeclarationCount) =? {partitioned_sum})
}}

definition{{
  name: sourceBounded,
  parameters: [],
  result: Bool,
  body: (((countSourceBytes) <=? 4194304) && ((countDeclarationCount) <=? 20000))
}}

definition{{
  name: noUnprovedDeclarations,
  parameters: [],
  result: Bool,
  body: (((countAxiomCount) =? 0) && ((countSorryCount) =? 0))
}}

theorem{{
  name: declaration_counts_partition,
  parameters: [],
  statement: ((declarationsPartitioned) = true),
  proof: reflexivity{{}}
}}

theorem{{
  name: source_is_bounded,
  parameters: [],
  statement: ((sourceBounded) = true),
  proof: reflexivity{{}}
}}

theorem{{
  name: {invariant},
  parameters: [],
  statement: ((noUnprovedDeclarations) = {invariant_body}),
  proof: reflexivity{{}}
}}

theorem{{
  name: digest_is_bound,
  parameters: [],
  statement: (((countDigestPrefix) =? {digest_nat}) = true),
  proof: reflexivity{{}}
}}
\\end{{semanticmodule}}
\\end{{lexlean}}
"""


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--limit", type=int, default=0, help="only generate the first N modules (pilot)")
    parser.add_argument("--only", nargs="*", default=[], help="generate only these relative .lean paths")
    args = parser.parse_args()
    root = args.root.resolve()
    sources = sorted(
        p for p in root.rglob("*.lean")
        if not any(part in EXCLUDED_DIRS for part in p.relative_to(root).parts)
        and not p.name.endswith(".generated.lean")
        and not p.name.startswith(".")
    )
    if args.only:
        wanted = {Path(item).resolve() for item in args.only}
        sources = [p for p in sources if p.resolve() in wanted]
    if args.limit:
        sources = sources[: args.limit]
    if not args.only and not args.limit:
        shutil.rmtree(root / "src", ignore_errors=True)
    assigned: list[tuple[Path, str]] = []
    for source in sources:
        assigned.append((source, module_name(source, root)))
    by_name: dict[str, list[int]] = {}
    for index, (_, name) in enumerate(assigned):
        by_name.setdefault(name.lower(), []).append(index)
    for indices in by_name.values():
        if len(indices) > 1:
            for index in indices:
                source, name = assigned[index]
                suffix = hashlib.sha1(str(source.relative_to(root)).encode()).hexdigest()[:8]
                assigned[index] = (source, name + "_" + suffix)
    generated = []
    names = []
    for source, name in assigned:
        rel = source.relative_to(root).as_posix()
        info = analyze(source.read_text(encoding="utf-8", errors="replace"))
        target = source.with_suffix(".lex.tex")
        target.write_text(render(name, rel, info), encoding="utf-8")
        mirrored = root / "src" / Path(*name.split(".")).with_suffix(".lex.tex")
        mirrored.parent.mkdir(parents=True, exist_ok=True)
        if mirrored.exists() and not (mirrored.samefile(target)):
            mirrored.unlink()
        if not mirrored.exists():
            try:
                os.link(target, mirrored)
            except OSError:
                mirrored.write_bytes(target.read_bytes())
        generated.append(target)
        names.append(name)
    entries = sorted(
        (Path("src") / Path(*name.split(".")).with_suffix(".lex.tex")).as_posix()
        for name in names
    )
    config = f"""spec = \"lexlean/project/1\"
name = \"multiplicity-lean4-lexlean\"
language = \"1.2\"
module_prefix = \"Lean4\"
source_roots = [\"src\"]
entrypoints = [{", ".join(repr(item).replace("'", "\"") for item in entries)}]
build_root = \".lexlean\"
lockfile = \"lexlean.lock\"
lean_workspace = \"lexlean-workspace\"
lean_toolchain = \"leanprover/lean4:v4.32.2\"

[[lexicon_source]]
package = \"lean4.titles\"
kind = \"path\"
path = \"language/lean4.titles\"

[[lexicon_source]]
package = \"lexlean.std.bool\"
kind = \"builtin\"

[[lexicon_source]]
package = \"lexlean.std.nat\"
kind = \"builtin\"

[limits]
max_file_bytes = 4194304
max_total_source_bytes = 67108864
max_primitive_atoms = 2000000
max_token_lattice_edges = 4000000
max_parse_states = 4000000
max_ir_nodes = 2000000
max_scope_depth = 1024
max_import_depth = 128
max_diagnostics = 256
max_child_output_bytes = 16777216
child_timeout_ms = 300000
"""
    (root / "lexlean.toml").write_text(config, encoding="utf-8")
    print(f"generated {len(generated)} LexLean sibling modules")
    if generated:
        print("first:", generated[0].relative_to(root))
        print("last:", generated[-1].relative_to(root))


if __name__ == "__main__":
    main()
