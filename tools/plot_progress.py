"""Plot the Git checkpoints and the size of representative Lean arguments."""
import csv
import re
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
                  xytext=(0, 7), textcoords="offset points", ha="center", va="bottom", fontsize=8)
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
fig.text(.073, .279, "Source lines in three arguments from the second round", fontsize=13, weight="bold")
for i, (label, paths) in enumerate(cases):
    ax = fig.add_subplot(grid[1, 2*i:2*i+2])
    before, after = [sum(len(read_source(rev, p).splitlines()) for p in paths) for rev in (previous, "a177abad")]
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


def field_count(rev, path, structure):
    source = read_source(rev, path).decode()
    record = source.split(f"structure {structure} : Prop where\n", 1)[1]
    return len(re.match(r"(?:  \w+'? : [^\n]+\n)+", record).group().splitlines())


with (root / "docs/proof-reuse.csv").open() as stream:
    reuse = sorted(csv.DictReader(stream), key=lambda r: int(r["lines"]))

fig, (families, fields) = plt.subplots(1, 2, figsize=(12.7, 5.4), gridspec_kw={"width_ratios": [1.8, 1]})
fig.subplots_adjust(left=.21, right=.96, top=.74, bottom=.20, wspace=.26)
fig.text(.055, .91, "Sharing six existing theorems", fontsize=23, weight="bold")
fig.text(.056, .845, "Round 3   /   {:,} fewer imported lines across {:,} files".format(
    sum(int(r["lines"]) for r in reuse), sum(int(r["modules"]) for r in reuse)), fontsize=12, color=gray)
families.set_title("Lines removed from the import closure of Main", loc="left", fontsize=12, weight="bold", pad=12)
for y, row in enumerate(reuse):
    count = int(row["lines"])
    families.barh(y, count, height=.52, color=teal)
    families.text(count + 750, y, f"{count:,}", va="center", fontsize=10, weight="bold")
families.set_yticks(range(len(reuse)), [r["theorem"] for r in reuse])
families.set_xlim(0, max(int(r["lines"]) for r in reuse) * 1.20)
families.set_xticks([0, 10_000, 20_000, 30_000, 40_000], ["0", "10k", "20k", "30k", "40k"])
families.set_axisbelow(True)
families.grid(axis="x", alpha=.22)
families.spines["left"].set_visible(False)
families.tick_params(axis="y", length=0)

fields.set_title("Hypotheses supplied to theta", loc="left", fontsize=12, weight="bold", pad=12)
pair = "Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/"
for y, (title, folder, structure) in enumerate([
    ("Local theta inputs", "LocalTypeDictionary", "ThetaLocalInputs"),
    ("Unitary third-place hypotheses", "ThirdPlaceSeries", "UnitaryGroupThirdPlaceHypotheses"),
]):
    path = pair + folder + "/BernsteinUnitaryProductIrreducible"
    old, new = [field_count(rev, path, structure) for rev in ("dcb7956", "187baa68")]
    fields.text(0, y + .33, title, fontsize=10, color=gray)
    fields.text(0, y + .055, f"{old} → {new}", fontsize=19, weight="bold")
    fields.barh(y - .18, old, color=rule, height=.13)
    fields.barh(y - .18, new, color=teal, height=.13)
fields.set_xlim(0, 60)
fields.set_ylim(-.50, 1.63)
fields.set_axis_off()
fig.text(.055, .073, "Each bar counts lines in files that became unreachable with one substitution. The six sets of files are disjoint.",
         fontsize=9, color=gray)
fig.text(.055, .035, "The green portion of each theta bar shows the fields retained after recompiling the consumers of the record.",
         fontsize=9, color=gray)
fig.savefig(root / "docs/proof-reuse.png", dpi=170)

# Plot the audit timings alongside the size of each verified source snapshot.
with (root / "docs/checkpoint-audits.csv").open() as stream:
    audits = list(csv.DictReader(stream))
sizes = {r["commit"]: r for r in rows}
snapshots = [sizes[a["commit"]] for a in audits]
labels = [a["checkpoint"].replace("Round ", "Round\n") for a in audits]
points = list(range(len(audits)))
runs = [(float(a["run_1_seconds"]), float(a["run_2_seconds"])) for a in audits]
means = [(a + b) / 2 for a, b in runs]

fig, axes = plt.subplots(1, 3, figsize=(12.7, 4.9))
fig.subplots_adjust(left=.078, right=.97, bottom=.22, top=.71, wspace=.42)
fig.text(.055, .90, "Verified proof checkpoints", fontsize=23, weight="bold")
fig.text(.056, .82, "Project source under src/ and wall time to audit the same five public statements",
         fontsize=12, color=gray)
metrics = [
    ("Lean files", [int(s["source_modules"]) for s in snapshots], lambda n: f"{n/1000:g}k"),
    ("Physical lines", [int(s["source_lines"]) for s in snapshots], lambda n: f"{n/1_000_000:g}m"),
    ("Cached Lean audit", means, lambda n: f"{n:g} s"),
]
for ax, (name, values, label_tick) in zip(axes, metrics):
    color = amber if ax is axes[-1] else teal
    ax.set_title(name, loc="left", weight="bold", fontsize=12, pad=12)
    ax.plot(points, values, color=color, marker="o", linewidth=2, zorder=3,
            label="Checkpoint" if ax is axes[-1] else None)
    ax.set_xticks(points, labels)
    ax.yaxis.set_major_formatter(FuncFormatter(lambda value, _, fmt=label_tick: fmt(value)))
    ax.yaxis.set_major_locator(MaxNLocator(nbins=4))
    ax.margins(x=.09, y=.18)
    ax.grid(axis="y", alpha=.22)
axes[-1].vlines(points, [min(pair) for pair in runs], [max(pair) for pair in runs], color=amber, lw=2)
for i, pair in enumerate(runs):
    axes[-1].plot([i, i], pair, linestyle="none", marker="_", color=amber, ms=9)
for first_key, second_key, marker, pair_color, label in [
    ("paired_run_1_seconds", "paired_run_2_seconds", "D", teal, "Rounds 3 & 4"),
    ("round_4_7_run_1_seconds", "round_4_7_run_2_seconds", "s", gray, "Rounds 4 & 7"),
]:
    paired = [(i, (float(a[first_key]) + float(a[second_key])) / 2)
              for i, a in enumerate(audits) if a.get(first_key)]
    if paired:
        x, y = zip(*paired)
        axes[-1].plot(x, y, color=pair_color, marker=marker, markerfacecolor=paper, linestyle=":",
                      markersize=5, label=label, zorder=4)
axes[-1].legend(loc="upper left", frameon=False, fontsize=7)
fig.text(.055, .084, "Dots and whiskers show the mean and range of two runs. Open markers connect checkpoints timed in the same session.",
         fontsize=9, color=gray)
fig.text(.055, .039, "Lean 4.33.1  ·  8 threads  ·  prebuilt proof modules  ·  public types, axiom dependencies and imported modules",
         fontsize=9, color=gray)
fig.savefig(root / "docs/checkpoint-stats.png", dpi=170)
