"""Render the proof-size history in docs/progress.csv and the edited import hubs."""

import csv
import subprocess
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

root = Path(__file__).resolve().parents[1]
with (root / "docs/progress.csv").open() as stream:
    rows = list(csv.DictReader(stream))
initial = int(rows[0]["source_lines"])
steps = list(range(len(rows)))
tracked = [(initial - int(r["source_lines"])) / 1000 for r in rows]
imported = [(initial - int(r["main_lines"])) / 1000 for r in rows]

paper, ink, muted = "#f7f5ef", "#152d3a", "#546c74"
teal, orange = "#007c7a", "#bf591e"
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10, "axes.spines.top": False,
                     "axes.spines.right": False, "figure.facecolor": paper, "axes.facecolor": paper,
                     "axes.labelcolor": muted, "xtick.color": muted, "ytick.color": muted,
                     "axes.edgecolor": "#adbfbc", "text.color": ink})
fig, (hist, hubs) = plt.subplots(1, 2, figsize=(12, 4.8), gridspec_kw={"width_ratios": [1.1, 1]})
fig.subplots_adjust(left=.075, right=.965, top=.79, bottom=.19, wspace=.36)
fig.suptitle("Simplifying the RH proof", x=.075, y=.96, ha="left", fontsize=22, weight="bold")
hist.set_title("Source lines saved since the import", loc="left", pad=13, weight="bold", fontsize=12)
hist.fill_between(steps, tracked, imported, color=teal, alpha=.09)
hist.plot(steps, imported, color=teal, marker="o", label="Reachable from Main", linewidth=2.5)
hist.plot(steps, tracked, color=orange, marker="s", label="Tracked under src/", linewidth=2,
          linestyle=(0, (4, 2)), markersize=4)
hist.set_xlabel("Checkpoint in Git history")
hist.set_ylabel("Physical Lean source lines")
hist.yaxis.set_major_formatter(FuncFormatter(lambda v, _: f"{v:,.0f}k" if v else "0"))
hist.set_ylim(-max(imported) * .045, max(imported) * 1.12)
hist.set_xticks(steps)
hist.grid(axis="y", alpha=.18)
hist.legend(loc="center left", frameon=False, fontsize=9)

modules = [
    ("Character bound → RH", "Development/AutomorphicArithmetic/CharacterBoxes/RiemannHypothesisOfEveryCharacter"),
    ("Local Langlands assembly", "Development/AutomorphicArithmetic/AutomorphicVarieties/ModularityArgument/ThresholdArguments/DenseThresholdCases/TemperedProductOfSquareIntegrable"),
    ("Theta-lift assembly", "Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/EveryCharacterOfLiteratureOfVWin"),
]
hubs.set_title("Direct imports in three proof files", loc="left", pad=13, weight="bold", fontsize=12)
for y, (label, path) in enumerate(reversed(modules)):
    def count_at(rev):
        source = subprocess.check_output(["git", "show", f"{rev}:src/{path}.lean"], cwd=root)
        return sum(line.startswith(b"import ") for line in source.splitlines())
    before, after = count_at(rows[0]["commit"]), count_at(rows[-1]["commit"])
    hubs.hlines(y, after, before, color="#afc7c0", linewidth=3)
    hubs.scatter([before], [y], s=55, facecolor=paper, edgecolor=ink, linewidth=1.5, zorder=3)
    hubs.scatter([after], [y], s=65, color=teal, zorder=3)
    hubs.text(0, y+.23, label, weight="bold", fontsize=10)
    hubs.text(after, y-.22, str(after), ha="center", color=teal, weight="bold")
    hubs.text(before, y-.22, str(before), ha="center", color=ink)
hubs.set_ylim(-.46, 2.56)
hubs.set_xlim(-8, 224)
hubs.set_yticks([])
hubs.set_xticks([0, 50, 100, 150, 200])
hubs.set_xlabel("Direct imports    ● simplified    ○ original")
hubs.spines["left"].set_visible(False)
fig.savefig(root / "docs/proof-progress.png", dpi=170)
