"""Compose typed proof pieces and record the outcome of Lean checks."""

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
import hashlib
from itertools import product
import json
from pathlib import Path
import re
import tempfile
from uuid import uuid4

ROOT = Path(__file__).resolve().parent
KINDS = {"concept", "proof", "measurement", "lemma"}


def identifier(value):
    if not isinstance(value, str) or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", value):
        raise ValueError(f"Invalid identifier {value!r}")
    return value


@dataclass
class Piece:
    inputs: dict
    outputs: dict
    terms: dict


@dataclass
class Shape:
    nodes: dict
    links: dict
    exports: dict

    def inputs(self, blocks):
        return {
            f"{node}.{port}": typ
            for node, block in self.nodes.items()
            for port, typ in blocks[block].inputs.items()
            if f"{node}.{port}" not in self.links
        }

    def outputs(self, blocks):
        return {
            name: port_type(self, blocks, endpoint, "outputs")
            for name, endpoint in self.exports.items()
        }

    def ordered_nodes(self):
        dependencies = {node: set() for node in self.nodes}
        for target, source in self.links.items():
            dependencies[target.split(".")[0]].add(source.split(".")[0])
        ordered = []
        while dependencies:
            ready = [node for node, parents in dependencies.items() if not parents]
            if not ready:
                raise ValueError("Wiring contains a cycle")
            ordered.extend(ready)
            for node in ready:
                del dependencies[node]
            for parents in dependencies.values():
                parents.difference_update(ready)
        return ordered

    def document(self):
        return {"nodes": self.nodes, "links": self.links, "exports": self.exports}


def port_type(shape, blocks, endpoint, direction):
    try:
        node, name = endpoint.split(".")
        return getattr(blocks[shape.nodes[node]], direction)[name]
    except (ValueError, KeyError) as error:
        raise ValueError(f"Unknown {direction} endpoint {endpoint!r}") from error


def load_catalog(directory):
    records = {path.stem: json.loads(path.read_text()) for path in sorted(directory.glob("*.json"))}
    blocks, shapes = {}, {}
    for name, record in records.items():
        identifier(name)
        if not record["description"].strip():
            raise ValueError(f"{name} requires a description")
        if record["kind"] == "group":
            continue
        if record["kind"] not in KINDS:
            raise ValueError(f"Unknown kind for {name}")
        for ports in (record["inputs"], record["outputs"]):
            for port, typ in ports.items():
                identifier(port)
                if not isinstance(typ, str) or not typ.strip():
                    raise ValueError(f"Missing Lean type for {name}.{port}")
        if not record["outputs"] or record["outputs"].keys() != record["terms"].keys():
            raise ValueError(f"{name} needs one term for each output")
        block = blocks[name] = Piece(record["inputs"], record["outputs"], record["terms"])
        shapes[name] = Shape({"piece": name}, {}, {port: f"piece.{port}" for port in block.outputs})
    for name, record in records.items():
        if record["kind"] != "group":
            continue
        shape = Shape(record["nodes"], record["links"], record["exports"])
        validate_shape(shape, blocks)
        shapes[name] = shape
    return records, blocks, shapes


def validate_shape(shape, blocks):
    if not shape.nodes or not shape.exports:
        raise ValueError("A shape needs nodes and exported ports")
    for node, name in shape.nodes.items():
        identifier(node)
        if name not in blocks:
            raise ValueError(f"Unknown block {name}")
    for target, source in shape.links.items():
        if port_type(shape, blocks, target, "inputs") != port_type(shape, blocks, source, "outputs"):
            raise ValueError(f"Port types differ: {source} -> {target}")
    for name in shape.exports:
        identifier(name)
    shape.outputs(blocks)
    shape.ordered_nodes()


def renamed(shape, prefix):
    return Shape(
        {prefix + node: block for node, block in shape.nodes.items()},
        {prefix + target: prefix + source for target, source in shape.links.items()},
        {prefix + port: prefix + source for port, source in shape.exports.items()},
    )


def fits(left, right, blocks):
    left, right = renamed(left, "left_"), renamed(right, "right_")
    choices = {}
    for source, target in ((left, right), (right, left)):
        for inlet, in_type in target.inputs(blocks).items():
            options = [
                source.exports[port] for port, out_type in source.outputs(blocks).items()
                if out_type == in_type
            ]
            if options:
                choices[inlet] = [None, *dict.fromkeys(options)]
    for assignment in product(*choices.values()):
        added = {port: source for port, source in zip(choices, assignment) if source is not None}
        if not added:
            continue
        shape = Shape(
            left.nodes | right.nodes, left.links | right.links | added, left.exports | right.exports
        )
        try:
            shape.ordered_nodes()
        except ValueError:
            continue
        yield shape


def lean_source(shape, blocks, prelude):
    lines = [prelude, "namespace LemmaPilotFit", "set_option linter.defProp false", ""]
    external = shape.inputs(blocks)
    parameters = {endpoint: f"input_{index}" for index, endpoint in enumerate(external)}
    binders = "".join(f" ({parameters[port]} : {typ})" for port, typ in external.items())
    arguments = "".join(f" {name}" for name in parameters.values())
    values = dict(parameters)
    audits = []
    # Generate a separate definition for each output so every node receives an axiom audit.
    for node in shape.ordered_nodes():
        block = blocks[shape.nodes[node]]
        for port, typ in block.outputs.items():
            name = f"node_{len(audits)}"
            audits.append(name)
            lines.append(f"def {name}{binders} : {typ} := by")
            local_binders = "".join(f" ({inlet} : {typ})" for inlet, typ in block.inputs.items())
            term = "(" + block.terms[port].replace("\n", "\n  ") + f" : {typ})"
            if local_binders:
                supplied = []
                for inlet in block.inputs:
                    target = f"{node}.{inlet}"
                    supplied.append(f"({values[shape.links.get(target, target)]})")
                lines.append(f"  exact (fun{local_binders} => ({term})) " + " ".join(supplied))
            else:
                lines.append(f"  exact ({term})")
            values[f"{node}.{port}"] = f"{name}{arguments}"
    for port, endpoint in shape.exports.items():
        name = f"export_{port}"
        audits.append(name)
        lines.append(f"def {name}{binders} : {shape.outputs(blocks)[port]} := {values[endpoint]}")
    lines.append("end LemmaPilotFit")
    names = [f"LemmaPilotFit.{name}" for name in audits]
    return "\n".join(lines + [f"#print axioms {name}" for name in names]) + "\n", names


def catalog_prelude(catalog):
    """Inline catalog-local Lean fragments, hoisting their import headers."""
    prelude = catalog / "prelude.lean"
    manifest = catalog / "prelude.sources"
    if not manifest.exists():
        return prelude.read_text() if prelude.exists() else ""
    imports, fragments = {}, []
    for filename in manifest.read_text().splitlines():
        if not filename.strip():
            continue
        path = catalog / filename.strip()
        body = []
        for line in path.read_text().splitlines():
            if re.fullmatch(r"import [A-Za-z0-9_.]+", line):
                imports[line] = None
            else:
                body.append(line)
        fragments.append("\n".join(body))
    if prelude.exists():
        fragments.append(prelude.read_text())
    return "\n".join([*imports, *fragments])


def check_fit(shape, blocks, options):
    from pilot import verify_trial

    source, declarations = lean_source(shape, blocks, catalog_prelude(options.catalog))
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "Fit.lean"
        workspace = options.lean_workspace.resolve()
        result = verify_trial(workspace, options.lean, source, path, declarations)
        diagnostics = result["diagnostics"].replace(str(path), "Fit.lean")
        result["diagnostics"] = diagnostics.replace(str(workspace), "<lean-workspace>")
    executable = [options.lean.name] if options.lean else ["lake", "env", "lean"]
    toolchain_file = options.lean_workspace / "lean-toolchain"
    toolchain = toolchain_file.read_text().strip() if toolchain_file.is_file() else None
    return {
        "checker": executable, "workspace_toolchain": toolchain, "source": source,
        "source_sha256": hashlib.sha256(source.encode()).hexdigest(), **result,
    }


def describe(shape, blocks):
    parents = {node: set() for node in shape.nodes}
    children = {node: set() for node in shape.nodes}
    for target, source in shape.links.items():
        parent, child = source.split(".")[0], target.split(".")[0]
        parents[child].add(parent)
        children[parent].add(child)
    return {
        **shape.document(), "open_inputs": shape.inputs(blocks), "outputs": shape.outputs(blocks),
        "branch_points": [node for node in children if len(children[node]) > 1],
        "join_points": [node for node in parents if len(parents[node]) > 1],
    }


def record_attempt(options, selected, shape, blocks, records, result):
    members = set(shape.nodes.values())
    pending = list(selected)
    while pending:
        name = pending.pop()
        if name not in members:
            members.add(name)
            pending.extend(records.get(name, {}).get("composed_from", []))
    members = sorted(identifier(name) for name in members)
    now = datetime.now(timezone.utc)
    run_id = now.strftime("%Y%m%dT%H%M%SZ") + "-" + uuid4().hex
    observations = options.catalog / "observations"
    receipts = observations / "runs"
    receipts.mkdir(parents=True, exist_ok=True)
    event = {
        "id": run_id, "observed_at": now.isoformat(), "selected": selected,
        "shape": describe(shape, blocks), **result,
    }
    (receipts / f"{run_id}.json").write_text(json.dumps(event, indent=2) + "\n")
    for name in members:
        journal = observations / "by-piece" / name
        journal.mkdir(parents=True, exist_ok=True)
        summary = {
            "run": f"../../runs/{run_id}.json", "status": result["status"],
            "instances": [node for node, block in shape.nodes.items() if block == name],
        }
        (journal / f"{run_id}.json").write_text(json.dumps(summary, indent=2) + "\n")
    return run_id


def add_command(commands):
    command = commands.add_parser("pieces", help=__doc__)
    command.add_argument("--catalog", type=Path, default=ROOT / "pieces")
    command.add_argument("--lean", type=Path)
    command.add_argument("--lean-workspace", type=Path, default=ROOT)
    actions = command.add_subparsers(dest="action", required=True)
    actions.add_parser("list")
    for action in ("show", "check"):
        actions.add_parser(action).add_argument("name")
    discover = actions.add_parser("discover", help="Look for placements throughout the catalog")
    discover.add_argument("name")
    discover.add_argument("--closed", action="store_true", help="Require zero remaining inputs")
    fit = actions.add_parser("fit")
    fit.add_argument("piece")
    fit.add_argument("placement")
    fit.add_argument("--candidate", type=int, help="Check this one-based candidate")
    fit.add_argument("--save", help="Save the verified candidate as a reusable group")


def run_command(options):
    if options.lean:
        options.lean = options.lean.resolve()
    records, blocks, shapes = load_catalog(options.catalog)
    if options.action == "list":
        return {name: record["kind"] for name, record in records.items()}, 0
    if options.action == "discover":
        subject = shapes[options.name]
        return [
            {"placement": name, "candidate": index, **describe(shape, blocks)}
            for name, placement in sorted(shapes.items())
            for index, shape in enumerate(fits(subject, placement, blocks), 1)
            if not options.closed or not shape.inputs(blocks)
        ], 0
    if options.action == "show":
        journal = options.catalog / "observations" / "by-piece" / options.name
        return {
            "record": records[options.name], **describe(shapes[options.name], blocks),
            "observations": [json.loads(path.read_text()) for path in sorted(journal.glob("*.json"))],
        }, 0

    save_path = None
    if options.action == "fit":
        selected = [options.piece, options.placement]
        candidates = fits(*(shapes[name] for name in selected), blocks)
        if options.candidate is None:
            if options.save:
                raise ValueError("--save requires --candidate")
            return [{"candidate": index, **describe(shape, blocks)}
                    for index, shape in enumerate(candidates, 1)], 0
        shape = next((shape for index, shape in enumerate(candidates, 1)
                      if index == options.candidate), None)
        if shape is None:
            raise ValueError("Candidate number is out of range")
        if options.save:
            save_path = options.catalog / (identifier(options.save) + ".json")
            if save_path.exists():
                raise ValueError(f"Piece already exists: {options.save}")
    else:
        selected = [options.name]
        shape = shapes[options.name]

    result = check_fit(shape, blocks, options)
    verified = result["status"] == "verified"
    members = selected
    if save_path and verified:
        with save_path.open("x") as stream:
            json.dump({
                "kind": "group", "description": f"Composition of {' and '.join(selected)}.",
                "composed_from": selected, **shape.document(),
            }, stream, indent=2)
            stream.write("\n")
        members = [*selected, options.save]
    run_id = record_attempt(options, members, shape, blocks, records, result)
    return {"run": run_id, "status": result["status"], "diagnostics": result["diagnostics"]}, 0 if verified else 1
