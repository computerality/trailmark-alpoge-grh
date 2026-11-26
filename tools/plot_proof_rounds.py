"""Compare rounds five through seven using tracked source and per-commit import counts."""
import csv
import subprocess
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

root = Path(__file__).resolve().parents[1]
before, imports, cohomology, sharing = "6ec153b3", "9a9dec1a", "5630c6f6", "5ef070dc"
with (root / "docs/progress.csv").open() as stream:
    by_commit = {row["commit"]: row for row in csv.DictReader(stream)}

def source(rev, path):
    return subprocess.check_output(["git", "show", f"{rev}:src/{path}.lean"],
                                   cwd=root, text=True).splitlines()

def theorem_lines(rev, path, name):
    lines = source(rev, path)
    start = next(i for i, line in enumerate(lines) if line.startswith(f"theorem {name} "))
    end = start + 1
    while end < len(lines) and (not lines[end] or lines[end][0].isspace()):
        end += 1
    while not lines[end - 1].strip():
        end -= 1
    return end - start

paper, ink, muted, teal, copper, grid = "#f7f5ef", "#183a44", "#536e70", "#087c6a", "#ad542a", "#d9e2dc"
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10, "figure.facecolor": paper,
                     "axes.facecolor": paper, "text.color": ink, "xtick.color": muted,
                     "ytick.color": ink, "axes.labelcolor": muted, "axes.axisbelow": True})
fig, (left, right) = plt.subplots(1, 2, figsize=(13.2, 5.4))
fig.subplots_adjust(left=.245, right=.95, bottom=.25, top=.70, wspace=.99)
fig.text(.055, .91, "Three more passes through the proof", size=23, weight="bold")
net = int(by_commit[before]["main_lines"]) - int(by_commit[sharing]["main_lines"])
fig.text(.057, .837, f"{net:,} fewer physical lines reachable from Main across the three passes",
         size=13, color=muted)
for axis in (left, right):
    axis.spines[:].set_visible(False)
    axis.tick_params(axis="both", length=0, pad=6)
    axis.grid(axis="x", color=grid, linewidth=.8)
    axis.set_ylim(-.55, 2.65)

left.set_title("Lines removed from the import graph", weight="bold", size=12, loc="left", pad=10)
stages = [before, imports, cohomology, sharing]
saved = [int(by_commit[a]["main_lines"]) - int(by_commit[b]["main_lines"])
         for a, b in zip(stages, stages[1:])]
left.set_yticks([2, 1, 0], ["Precise imports", "Cohomology arguments", "Nine shared theorems"])
left.barh([2, 1, 0], saved, height=.34, color=[teal, copper, teal], zorder=2)
for y, value in zip([2, 1, 0], saved):
    left.text(value + max(saved) * .025, y, f"{value:,}", va="center", weight="bold")
left.set_xlim(0, max(saved) * 1.32)
left.set_xticks([0, 20000, 40000, 60000], ["0", "20k", "40k", "60k"])

right.set_title("Lines in each cohomology argument", weight="bold", size=12, loc="left", pad=10)
expanded_dir = "Development/AutomorphicArithmetic/IntegralCasts/CapelliIdentities/"
arguments = [
    ("Coboundary", "CoboundaryOfGenerator",
     "Development/AutomorphicArithmetic/AutomorphicVarieties/GaloisLibrary/KummerTheory/CobOfGen",
     "UpperTheory.V.Kum.cobOfGen"),
    ("Finite cohomology", "FiniteCohomologyOfTrivialOfCyclic",
     "GroundTheory/ProfiniteCohomology/RestrictedRamification/Finite",
     "finite_cohomology_of_trivial_of_cyclic"),
    ("Lattice cocycles", "FgZ1T", "Development/AutomorphicSpectrum/Proofs/NonGaloisProofs/T2SpaceOfLatticeNhdsBasis",
     "fg_Z1T"),
]
right.set_yticks([2, 1, 0], [item[0] for item in arguments])
right.set_xscale("log")
right.set_xlim(12, 3000)
right.set_xticks([30, 100, 300, 1000])
right.xaxis.set_major_formatter(FuncFormatter(lambda x, _: f"{x:,.0f}"))
right.minorticks_off()
for y, (_, expanded, caller, theorem) in zip([2, 1, 0], arguments):
    old = len(source(before, expanded_dir + expanded)) + theorem_lines(before, caller, theorem)
    new = theorem_lines(cohomology, caller, theorem)
    right.plot([new, old], [y, y], color=grid, linewidth=4, solid_capstyle="round")
    right.scatter([old], [y], s=54, facecolors=paper, edgecolors=copper, linewidths=1.9, zorder=3)
    right.scatter([new], [y], s=54, color=teal, zorder=3)
    for x, color in [(old, copper), (new, teal)]:
        right.annotate(f"{x:,}", (x, y), xytext=(0, 9), textcoords="offset points",
                       ha="center", color=color, weight="bold")
right.set_xlabel("Physical lines  ·  log scale", labelpad=8)
fig.text(.056, .105, "The bars show the net change in reachable source, including edits to the retained files.",
         size=9, color=muted)
fig.text(.056, .06, "Open dots include the earlier public theorem and its dedicated expanded file. Filled dots count the rewritten public theorem.",
         size=9, color=muted)
fig.savefig(root / "docs/proof-rounds.png", dpi=170)
