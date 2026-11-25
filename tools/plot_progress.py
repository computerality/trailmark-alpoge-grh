"""Plot the Git checkpoints and the size of representative Lean arguments."""
import csv
import subprocess
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter, MaxNLocator

root = Path(__file__).resolve().parents[1]
with (root / "docs/progress.csv").open() as stream:
    rows = list(csv.DictReader(stream))
first, last = rows[0]["commit"], rows[-1]["commit"]
previous = "00f2da0"

def read_source(rev, path):
    filename = f"src/{path}.lean"
    if not subprocess.check_output(["git", "ls-tree", "--name-only", rev, "--", filename], cwd=root):
        return b""
    return subprocess.check_output(["git", "show", f"{rev}:{filename}"], cwd=root)

paper, ink, gray = "#f6f4ed", "#153541", "#536a70"
teal, amber, rule = "#007768", "#ab4c20", "#c2d2ca"
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10, "figure.facecolor": paper,
                     "axes.facecolor": paper, "axes.spines.top": False, "axes.spines.right": False,
                     "axes.edgecolor": rule, "text.color": ink, "axes.labelcolor": gray,
                     "xtick.color": gray, "ytick.color": gray})
fig = plt.figure(figsize=(13, 7.1))
grid = fig.add_gridspec(2, 6, left=.073, right=.96, bottom=.10, top=.82,
                        height_ratios=[3.8, 1], hspace=.85, wspace=.88)
hist, hubs = fig.add_subplot(grid[0, :3]), fig.add_subplot(grid[0, 3:])
fig.text(.073, .94, "Simplifying the RH formalization", fontsize=24, weight="bold")
initial = int(rows[0]["source_lines"])
saved = initial - int(rows[-1]["source_lines"])
files = int(rows[0]["source_modules"]) - int(rows[-1]["source_modules"])
fig.text(.074, .895, f"{saved:,} fewer Lean lines  ·  {files:,} fewer modules  ·  five public theorem statements",
         fontsize=12, color=gray)

steps = range(len(rows))
tracked = [initial - int(r["source_lines"]) for r in rows]
imported = [initial - int(r["main_lines"]) for r in rows]
hist.set_title("Lines saved at each source commit", loc="left", pad=10, weight="bold", fontsize=13)
hist.fill_between(steps, tracked, imported, color=teal, alpha=.09)
hist.plot(steps, imported, color=teal, marker="o", markersize=4, linewidth=2, label="Reachable from Main")
hist.plot(steps, tracked, color=amber, marker="s", markersize=4, linewidth=1.8,
          linestyle=(0, (4, 2)), label="Tracked under src/")
trials = [i for i, r in enumerate(rows) if r["commit"][:7] in {"c814e7e", "ad14760"}]
if trials:
    hist.scatter(trials, [imported[i] for i in trials], s=29, facecolor=paper, edgecolor=teal, zorder=3)
    hist.annotate("Before four imports were restored", (trials[0], imported[trials[0]]),
                  xytext=(-10, 0), textcoords="offset points", ha="right", va="center", fontsize=8)
hist.yaxis.set_major_formatter(FuncFormatter(lambda v, _: f"{v/1e6:g}m" if v >= 1e6
                                            else (f"{v/1000:g}k" if v else "0")))
hist.yaxis.set_major_locator(MaxNLocator(5))
hist.xaxis.set_major_locator(MaxNLocator(nbins=9, integer=True))
hist.set_xlabel("Source commit in chronological order")
hist.grid(axis="y", alpha=.23)
hist.legend(loc="center right", frameon=False, fontsize=9)
hist.set_ylim(-max(imported)*.045, max(imported)*1.12)

threshold = "Development/AutomorphicArithmetic/AutomorphicVarieties/ModularityArgument/ThresholdArguments/DenseThresholdCases/"
theta = "Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/"
height = "GroundTheory/HeightsAndTheta/Heights/LocalFiniteness/KeyFormulaVanishingCechMultInvariants"
imports = [
    ("Character bound → RH", "Development/AutomorphicArithmetic/CharacterBoxes/RiemannHypothesisOfEveryCharacter"),
    ("Height lemmas", height),
    ("Patching hypotheses", threshold + "PublishedHypothesesFromPatching"),
    ("Theta grid", theta + "SiegelEisensteinSecondTermHypotheses"),
]
hubs.set_title("Direct imports, original to current", loc="left", pad=10, weight="bold", fontsize=13)
for y, (label, path) in enumerate(reversed(imports)):
    before, after = [sum(l.startswith(b"import ") for l in read_source(rev, path).splitlines())
                     for rev in (first, last)]
    hubs.hlines(y, after, before, color=rule, linewidth=3)
    hubs.scatter([before], [y], s=48, facecolor=paper, edgecolor=ink, zorder=3)
    hubs.scatter([after], [y], s=48, color=teal, zorder=3)
    hubs.text(0, y+.20, label, weight="bold", fontsize=10)
    hubs.text(222, y, f"{before} → {after}", ha="left", va="center", fontsize=9, color=gray)
hubs.set_xlim(-5, 269)
hubs.set_ylim(-.5, 3.65)
hubs.set_yticks([])
hubs.set_xticks([0, 50, 100, 150, 200])
hubs.set_xlabel("Direct module imports")
hubs.spines["left"].set_visible(False)
hubs.grid(axis="x", alpha=.15)

capelli = "Development/AutomorphicArithmetic/IntegralCasts/CapelliIdentities/"
hilbert = "CompanionTheory/RealGroups/DiscreteSeries/DiscreteSeriesClassification/HilbertSpaceModels/"
second_hilbert = "Development/WeilBound/RepresentationTheoryGL/DiscreteSeries/DiscreteSeriesCovers/DiscreteSeriesHilbert/"
cases = [
    ("Hilbert lowest weight", [capelli+"HloweqTransfer", capelli+"ComplexNormedInstanceCompat",
                              hilbert+"HilbertLowestWeightOfInputs", second_hilbert+"HilbertLowestWeightOfInputs"]),
    ("Automorphic window inputs", [threshold+"VwinOfRow", threshold+"TopMainZj",
                                  threshold+"TemperedProductOfSquareIntegrable"]),
    ("Height lemmas", [height]),
]
fig.text(.073, .279, "Source lines in three arguments this round", fontsize=13, weight="bold")
for i, (label, paths) in enumerate(cases):
    ax = fig.add_subplot(grid[1, 2*i:2*i+2])
    before, after = [sum(len(read_source(rev, p).splitlines()) for p in paths) for rev in (previous, last)]
    ax.set_xlim(0, 1)
    ax.set_ylim(0, 1)
    ax.set_axis_off()
    ax.text(0, .86, label, fontsize=10, color=gray)
    ax.text(0, .39, f"{before:,} → {after:,}", fontsize=18, weight="bold")
    ax.barh(.10, 1, height=.12, color=rule)
    ax.barh(.10, after / before, height=.12, color=teal)
fig.text(.073, .04, "Bottom bars show the fraction of the preceding checkpoint’s lines retained in the named files.",
         color=gray, fontsize=9)
fig.savefig(root / "docs/proof-progress.png", dpi=170)
