"""Check the five public results against a Mathlib-only specification with con-leche."""

import argparse
import os
from pathlib import Path
import subprocess
import tempfile

cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("checker", help="path to the con-leche executable")
cli.add_argument("--jobs", type=int, default=4)
args = cli.parse_args()

root = Path(__file__).resolve().parents[1]
libraries = [Path(p).resolve() for p in os.environ.get("LEAN_PATH", "").split(os.pathsep) if p]
projects = [p for p in libraries if (p / "Main.olean").is_file()]
if len(projects) != 1:
    cli.error("expected one built Main module on LEAN_PATH; run with lake env after building Main")
project = projects[0]
dependencies = os.pathsep.join(str(p) for p in libraries if p != project)
specification = root / "tools/fixtures/Challenge.lean"
obligations = [line.split()[1] for line in specification.read_text().splitlines() if line.startswith("axiom ")]
if len(set(obligations)) != 5 or len(obligations) != 5:
    raise ValueError("expected five distinct public obligations in the challenge")

with tempfile.TemporaryDirectory(prefix="rh-challenge-") as trusted:
    subprocess.run(["lean", "-R", specification.parent, "-o", Path(trusted) / "Challenge.olean", specification],
                   env={**os.environ, "LEAN_PATH": dependencies}, check=True)
    result = subprocess.run([
        args.checker, "--verified", f"--jobs={args.jobs}", "--olean", "--compare", "--progress=30s",
        f"--trusted-search-path={trusted}{os.pathsep}{dependencies}", f"--search-path={project}",
        *(f"--constant={name}" for name in obligations), "--", "Challenge", "Main",
    ])
raise SystemExit(result.returncode)
