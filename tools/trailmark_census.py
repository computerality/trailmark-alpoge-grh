"""Index Lean files independently with Trailmark 0.9.1; emit one JSON record per module."""

import argparse
import json
import os
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from functools import cache
from pathlib import Path

from trailmark.parsers.lean import LeanParser


@cache
def parser():
    return LeanParser()


def measure(path):
    graph = parser().parse_file(str(path))
    kinds = Counter(node.kind.value for node in graph.nodes.values())
    return {
        "module": ".".join(path.with_suffix("").parts),
        "imports": graph.dependencies,
        "kinds": kinds,
        "edges": len(graph.edges),
        "diagnostics": len(graph.parse_diagnostics),
    }


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("src", type=Path)
    cli.add_argument("--workers", type=int, default=4)
    args = cli.parse_args()
    os.chdir(args.src)
    paths = sorted(Path(".").rglob("*.lean"))
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        for record in pool.map(measure, paths, chunksize=8):
            print(json.dumps(record, ensure_ascii=False))
