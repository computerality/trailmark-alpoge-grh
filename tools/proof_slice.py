"""Measure the project-local import closure of Main from a matching Trailmark census."""

import argparse
import json
from pathlib import Path

cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("src", type=Path)
cli.add_argument("census", type=Path)
cli.add_argument("--root", default="Main")
cli.add_argument("--outside", type=Path, help="write the project-relative paths outside the closure")
cli.add_argument("--loaded", type=Path, help="compare the closure with the module list from tools/Audit.lean")
args = cli.parse_args()

imports = {}
with args.census.open() as census:
    for row in census:
        record = json.loads(row)
        imports[record["module"]] = set(record["imports"])

files = {}
lines = {}
for path in args.src.rglob("*.lean"):
    name = ".".join(path.relative_to(args.src).with_suffix("").parts)
    source = path.read_bytes()
    # These snapshots use the legacy Lean single-module-per-line import syntax.
    headers = {line[7:].decode() for line in source.splitlines() if line.startswith(b"import ")}
    if name not in imports or headers != imports[name]:
        raise ValueError(f"Trailmark/source import mismatch in {name}")
    files[name] = path
    lines[name] = source.count(b"\n") + int(bool(source) and not source.endswith(b"\n"))

if files.keys() != imports.keys():
    raise ValueError("Census and source have different module inventories")
if args.root not in files:
    raise ValueError(f"Unknown root {args.root}")
local_roots = {name.split(".")[0] for name in files}
for name, dependencies in imports.items():
    for dep in dependencies:
        if dep.split(".")[0] in local_roots and dep not in files:
            raise ValueError(f"Missing local import {dep} in {name}")

reachable = set()
todo = [args.root]
while todo:
    name = todo.pop()
    if name not in reachable:
        reachable.add(name)
        todo.extend(dep for dep in imports[name] if dep in files)
outside = files.keys() - reachable
if args.loaded:
    loaded = {n for n in args.loaded.read_text().splitlines() if n.partition(".")[0] in local_roots}
    if loaded != reachable:
        raise ValueError(f"Source/Lean mismatch. Missing in Lean: {sorted(reachable - loaded)[:10]}. "
                         f"Only in Lean: {sorted(loaded - reachable)[:10]}.")
if args.outside:
    with args.outside.open("w") as out:
        for name in sorted(outside):
            print(files[name].relative_to(args.src.parent), file=out)
print(json.dumps({
    "source_modules": len(files), "source_lines": sum(lines.values()),
    "reachable_modules": len(reachable), "reachable_lines": sum(lines[n] for n in reachable),
    "outside_modules": len(outside), "outside_lines": sum(lines[n] for n in outside),
}, indent=2))
