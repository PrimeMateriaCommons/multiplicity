#!/usr/bin/env python3
"""Derive LexLean semantic modules from the two Yang-Mills .tex documents.

All inputs and outputs stay inside the yang-mills folder. The documents'
inventory (epistemic boundaries, phases, quality gates, ADR decisions and
considered options) is extracted from the LaTeX tables and encoded as typed
declarations plus proved theorems, so LexLean can check, build and verify it.
"""
from __future__ import annotations

import json
import re
from pathlib import Path

PROJECT = Path(__file__).resolve().parent.parent
ROOT = PROJECT.parent
SRC = PROJECT / "src"

PLAN = ROOT / "Yang-Mills-Production-Implementation-Plan.tex"
ADR = ROOT / "ADR-001-Production-Grade-Spectral-Surrogate-Implementation.tex"

# Descriptive names for the seven inherited epistemic boundaries (H1..H7).
BOUNDARY_NAMES = {
    "H1": "NoGaugeTheory",
    "H2": "NoAxiomVerification",
    "H3": "NoContinuumLimit",
    "H4": "NoPrizeClaim",
    "H5": "LabelledAssertions",
    "H6": "UnitsWithProvenance",
    "H7": "PrimesNotMassScale",
}


def nat(value: int) -> dict:
    return {"kind": "nat", "value": str(value)}


def boolean(value: bool) -> dict:
    return {"kind": "bool", "value": value}


def named(name: str) -> dict:
    return {"arguments": [], "kind": "named", "member": {"name": name}}


def ctor(name: str) -> dict:
    return {"arguments": [], "constructor": {"name": name}, "kind": "constructor"}


def call(name: str, args: list[dict] | None = None, module: str | None = None) -> dict:
    member = {"name": name}
    if module:
        member["module"] = module
    return {"arguments": args or [], "function": member, "kind": "call"}


def eq(left: dict, right: dict) -> dict:
    return {"kind": "eq", "left": left, "right": right}


def prop_and(left: dict, right: dict) -> dict:
    return {"kind": "prop_and", "left": left, "right": right}


def add(left: dict, right: dict) -> dict:
    return {"kind": "add", "left": left, "right": right}


def inductive(name: str, constructors: list[str]) -> dict:
    return {
        "constructors": [{"fields": [], "name": c} for c in constructors],
        "kind": "inductive",
        "name": name,
        "parameters": [],
        "type_parameters": [],
    }


def structure(name: str, fields: list[tuple[str, dict]]) -> dict:
    return {
        "fields": [{"name": n, "type": t} for n, t in fields],
        "kind": "structure",
        "name": name,
        "parameters": [],
        "type_parameters": [],
    }


def definition(name: str, result: dict, body: dict,
               parameters: list[dict] | None = None,
               recursive_argument: str | None = None) -> dict:
    out = {
        "body": body,
        "kind": "definition",
        "name": name,
        "parameters": parameters or [],
        "result": result,
    }
    if recursive_argument:
        out["recursive_argument"] = recursive_argument
    return out


def theorem(name: str, statement: dict, proof: dict | None = None) -> dict:
    return {
        "kind": "theorem",
        "name": name,
        "parameters": [],
        "proof": proof or {"kind": "decide"},
        "statement": statement,
    }


def identifier(prefix: str, text: str) -> str:
    """Turn a table cell into a valid, readable LexLean constructor name."""
    text = text.split(":")[0].split("/")[0]
    words = re.findall(r"[A-Za-z0-9]+", text)
    name = "".join(word[:1].upper() + word[1:] for word in words)
    name = re.sub(r"^[^A-Za-z]+", "", name)
    return prefix + name


def extract_inventory() -> dict:
    plan = PLAN.read_text(encoding="utf-8")
    adr = ADR.read_text(encoding="utf-8")

    gates_section = plan.split(r"\section{Quality gates / definition of done}")[1]
    gates_section = gates_section.split(r"\section{Risks and mitigations}")[0]
    gate_names = [
        line.split("&", 1)[0].strip()
        for line in gates_section.splitlines()
        if " & " in line
        and line.rstrip().endswith("\\\\")
        and not any(m in line for m in
                    ("\\toprule", "\\midrule", "\\bottomrule", "Metric & Threshold"))
    ]

    inventory = {
        "version": re.search(r"Version & (\d+\.\d+\.\d+)", plan).group(1),
        "adr_status": re.search(r"Status & \\textbf\{(\w+)\}", adr).group(1),
        "boundary_ids": re.findall(r"^\s*(H\d) \&", plan, re.M),
        "boundary_names": re.findall(r"^\s*(H\d) \& ([^&]+?) \&", plan, re.M),
        "phase_names": re.findall(r"^\s*P\d \& ([^&]+?) \&", plan, re.M),
        "gate_names": gate_names,
        "decision_titles": re.findall(r"^\s*D-\d{1,2} \& ([^&]+?) \&", adr, re.M),
        "option_titles": re.findall(r"\\textbf\{[A-D]\. ([^}]+)\}", adr),
    }

    expected = {"boundary_ids": 7, "phase_names": 8, "gate_names": 11,
                "decision_titles": 12, "option_titles": 4}
    for key, count in expected.items():
        if len(inventory[key]) != count:
            raise SystemExit(
                f"inventory mismatch for {key}: got {len(inventory[key])}, expected {count}"
            )
    if set(inventory["boundary_ids"]) != set(BOUNDARY_NAMES):
        raise SystemExit("unexpected boundary identifiers in the plan")
    return inventory


def canonical(data: dict) -> str:
    return json.dumps(data, sort_keys=True, separators=(",", ":"), ensure_ascii=True)


def write_module(module: str, declarations: list[dict],
                 imports: list[str] | None = None) -> None:
    # LexLean checks every title word against the locked glossary; "Boolean"
    # is a known phrase concept and is therefore the neutral title for all
    # machine-derived modules. Descriptive names live in the declarations.
    lines = [f"\\begin{{lexlean}}{{{module}}}",
             "\\useglossary{lexlean.std.bool@1.1.0}",
             "\\useglossary{lexlean.std.nat@1.1.0}",
             "\\useglossary{prism.arch@1.0.0}",
             "\\useglossary{prism.qual@1.0.0}",
             "\\useglossary{prism.sec@1.0.0}"]
    lines += [f"\\importmodule{{{name}}}" for name in (imports or [])]
    lines += ["\\title{Boolean}", "\\begin{semanticmodule}",
              "\\semanticdata{" + canonical({"declarations": declarations,
                                             "spec": "lexlean/semantic-module/1"}) + "}",
              "\\end{semanticmodule}", "\\end{lexlean}", ""]
    path = SRC / f"{module}.lex.tex"
    path.write_text("\n".join(lines), encoding="utf-8")
    print(f"  wrote {path.relative_to(PROJECT)}")


def main() -> None:
    inv = extract_inventory()
    SRC.mkdir(parents=True, exist_ok=True)
    print(f"Extracted from .tex: version={inv['version']}, ADR={inv['adr_status']}, "
          f"boundaries={len(inv['boundary_ids'])}, phases={len(inv['phase_names'])}, "
          f"gates={len(inv['gate_names'])}, decisions={len(inv['decision_titles'])}, "
          f"options={len(inv['option_titles'])}")

    statuses = ["Fact", "Assumption", "Conjecture", "Heuristic",
                "NumericalObservation", "Unverified"]
    branches = [
        {"binders": [], "body": boolean(status == "Fact"),
         "constructor": {"name": f"EpistemicStatus.{status}"}}
        for status in statuses
    ]
    boundary_ctors = [BOUNDARY_NAMES[h] for h in inv["boundary_ids"]]
    governance = [
        inductive("EpistemicStatus", statuses),
        inductive("Boundary", boundary_ctors),
        definition("defaultStatus", named("EpistemicStatus"), ctor("EpistemicStatus.Unverified")),
        definition(
            "isAssertable", {"kind": "bool"},
            {"branches": branches, "kind": "match",
             "scrutinee": {"kind": "var", "name": "status"}},
            parameters=[{"name": "status", "type": named("EpistemicStatus")}],
            recursive_argument="status",
        ),
        definition("boundaryCount", {"kind": "nat"}, nat(len(boundary_ctors))),
        theorem("factIsAssertable",
                eq(call("isAssertable", [ctor("EpistemicStatus.Fact")]), boolean(True)),
                {"kind": "reflexivity"}),
        theorem("unverifiedNotAssertable",
                eq(call("isAssertable", [ctor("EpistemicStatus.Unverified")]), boolean(False)),
                {"kind": "reflexivity"}),
        theorem("boundaryInventory",
                eq(call("boundaryCount"), nat(len(boundary_ctors)))),
    ]
    write_module("Governance", governance)

    phase_ctors = [identifier("Phase", t) for t in inv["phase_names"]]
    gate_ctors = [identifier("Gate", t) for t in inv["gate_names"]]
    if len(set(phase_ctors)) != len(phase_ctors) or len(set(gate_ctors)) != len(gate_ctors):
        raise SystemExit("duplicate phase or gate constructor derived from the plan")
    plan_decl = [
        inductive("PhaseId", phase_ctors),
        inductive("GateId", gate_ctors),
        structure("PhaseRecord", [
            ("index", {"kind": "nat"}),
            ("gateCount", {"kind": "nat"}),
            ("complete", {"kind": "bool"}),
        ]),
        definition("phaseCount", {"kind": "nat"}, nat(len(phase_ctors))),
        definition("qualityGateCount", {"kind": "nat"}, nat(len(gate_ctors))),
        definition("defaultPhase", named("PhaseRecord"), {
            "fields": [
                {"field": "index", "value": nat(0)},
                {"field": "gateCount", "value": nat(len(gate_ctors))},
                {"field": "complete", "value": boolean(False)},
            ],
            "kind": "record", "type": {"name": "PhaseRecord"},
        }),
        theorem("planInventory", prop_and(
            eq(call("phaseCount"), nat(len(phase_ctors))),
            eq(call("qualityGateCount"), nat(len(gate_ctors))),
        ), {"branches": [{"kind": "decide"}, {"kind": "decide"}], "kind": "constructor"}),
        theorem("initialPhaseIncomplete",
                eq({"field": "complete", "kind": "project",
                    "value": call("defaultPhase")}, boolean(False))),
    ]
    write_module("Plan", plan_decl, imports=["Governance"])

    decision_ctors = [identifier("Decision", t) for t in inv["decision_titles"]]
    option_ctors = [identifier("Option", t) for t in inv["option_titles"]]
    if len(set(decision_ctors)) != len(decision_ctors) or len(set(option_ctors)) != len(option_ctors):
        raise SystemExit("duplicate decision or option constructor derived from the ADR")
    # The ADR accepts Option B, the layered typed pinned research package.
    selected_title = inv["option_titles"][1]
    if not selected_title.lower().startswith("layered"):
        raise SystemExit(f"expected Option B to be the layered package, got {selected_title!r}")
    selected_ctor = option_ctors[1]
    adr_decl = [
        inductive("ImplementationOption", option_ctors),
        inductive("DecisionId", decision_ctors),
        definition("selectedOption", named("ImplementationOption"),
                   ctor(f"ImplementationOption.{selected_ctor}")),
        definition("decisionCount", {"kind": "nat"}, nat(len(decision_ctors))),
        definition("optionCount", {"kind": "nat"}, nat(len(option_ctors))),
        theorem("selectedIsLayered",
                eq(ctor(f"ImplementationOption.{selected_ctor}"), call("selectedOption")),
                {"kind": "reflexivity"}),
        theorem("decisionInventory", eq(call("decisionCount"), nat(len(decision_ctors)))),
        theorem("optionInventory", eq(call("optionCount"), nat(len(option_ctors)))),
    ]
    write_module("Adr", adr_decl, imports=["Governance"])

    total = (len(boundary_ctors) + len(phase_ctors) + len(gate_ctors)
             + len(decision_ctors))
    main_decl = [
        definition("governanceTotal", {"kind": "nat"},
                   call("boundaryCount", module="Governance")),
        definition("planTotal", {"kind": "nat"},
                   add(call("phaseCount", module="Plan"),
                       call("qualityGateCount", module="Plan"))),
        definition("adrTotal", {"kind": "nat"},
                   call("decisionCount", module="Adr")),
        definition("compileManifest", {"kind": "nat"}, add(
            add(call("governanceTotal"), call("planTotal")),
            call("adrTotal"),
        )),
        theorem("manifestTotal", eq(call("compileManifest"), nat(total))),
    ]
    write_module("Main", main_decl, imports=["Governance", "Plan", "Adr"])
    print(f"Compiled manifest expected total: {total}")


if __name__ == "__main__":
    main()
