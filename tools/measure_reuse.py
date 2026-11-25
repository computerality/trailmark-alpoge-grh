"""Measure the effect of individual proof substitutions on a baseline Trailmark import graph."""

import argparse
import csv
from functools import cache
import json
from pathlib import Path
import subprocess
import sys

cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("revision", help="Git revision from which the census was made")
cli.add_argument("census", type=Path, help="JSON lines from trailmark_census.py")
cli.add_argument("pairs", type=Path, help="CSV with theorem, old_module and shared_module columns")
args = cli.parse_args()
root = Path(__file__).resolve().parents[1]
with args.census.open() as stream:
    graph = {row["module"]: row["imports"] for row in map(json.loads, stream)}


def reachable(start="Main", old=None, shared=None):
    seen = set()
    stack = [start]
    while stack:
        mod = stack.pop()
        if mod in seen:
            continue
        seen.add(mod)
        for dep in graph[mod]:
            if dep in graph:
                stack.append(shared if dep == old else dep)
    return seen


@cache
def source_lines(module):
    path = "src/" + module.replace(".", "/") + ".lean"
    blob = subprocess.check_output(["git", "cat-file", "blob", f"{args.revision}:{path}"], cwd=root)
    return blob.count(b"\n") + int(bool(blob) and not blob.endswith(b"\n"))


baseline = reachable()
out = csv.writer(sys.stdout, lineterminator="\n")
out.writerow(["theorem", "modules", "lines", "old_module", "shared_module"])
with args.pairs.open() as stream:
    for pair in csv.DictReader(stream):
        old, shared = pair["old_module"], pair["shared_module"]
        if old not in baseline or shared not in baseline:
            cli.error(f"the baseline must already import both proofs of {pair['theorem']}")
        if old in reachable(shared):
            cli.error(f"the proposed shared proof of {pair['theorem']} depends on the old module")
        removed = baseline - reachable(old=old, shared=shared)
        out.writerow([pair["theorem"], len(removed), sum(map(source_lines, removed)), old, shared])
