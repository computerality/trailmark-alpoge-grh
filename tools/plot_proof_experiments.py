"""Plot the fourth proof-simplification round from its Git snapshots and finite prime intervals."""

import argparse
from math import isqrt
from pathlib import Path
import subprocess

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("before", help="Git revision before the proof changes")
cli.add_argument("after", help="Git revision after the three retired modules were removed")
args = cli.parse_args()
root = Path(__file__).resolve().parents[1]

families = {
    "Product stabilizers": {"FixPiIff", "ThetaQ"},
    "Integral adeles": {"MulMemIntA", "LocalOrderCompletionSurjectiveFromIntegralAdeles"},
    "Double cosets": {"BorelApproximation", "ZeroContDiffOnSupported", "IwahoriDoubleCoset",
                     "MatchingTransferOf", "PLocOk", "RExpRead", "RExpReadOf"},
    "Free coordinates": {"FreeModuleQuotient", "FreeNQuot"},
    "Critical line": {"ClaimStrip", "RhOfRight"},
}
savings = dict.fromkeys(families, 0)
diff = subprocess.check_output(
    ["git", "diff", "--numstat", "--no-renames", args.before, args.after, "--", "src"], cwd=root, text=True)
for row in diff.splitlines():
    added, removed, filename = row.split("\t")
    family, = [label for label, names in families.items() if Path(filename).stem in names]
    savings[family] += int(removed) - int(added)

# The interval test admits primes with b < 2p and p + 3 ≤ a. The factorial test in
# Lean agrees with primality on these intervals, including its lower and upper cutoffs.
prime = [True] * 20001
prime[0] = prime[1] = False
for p in range(2, isqrt(len(prime) - 1) + 1):
    if prime[p]:
        for multiple in range(p * p, len(prime), p):
            prime[multiple] = False

starts, one_bin, two_bins = [], [], []
for a, target, r in [(100, 196, 13), (196, 1024, 31), (1024, 20000, 141)]:
    while a < target:
        b = a + a // 10
        assert r < b // 2 + 1 and a - 3 < (r + 1) ** 2
        assert a - 2 <= b // 2 + 2 ** (a.bit_length() - 1)
        eligible = [p for p in range(b // 2 + 1, a - 2) if prime[p]]
        starts.append(a)
        one_bin.append(20 * len(eligible) / a)
        two_bins.append(20 * sum(4 if 4 * p <= 3 * a else 3 for p in eligible) / (3*a))
        a = b + 1
misses = [i for i, ratio in enumerate(one_bin) if ratio < 1]
assert len(starts) == 57 and len(misses) == 7 and min(two_bins) >= 1

paper, ink, gray, teal, amber = "#f6f4ed", "#153541", "#536a70", "#007768", "#ab4c20"
plt.rcParams.update({"figure.facecolor": paper, "axes.facecolor": paper, "text.color": ink,
                     "axes.labelcolor": gray, "xtick.color": gray, "ytick.color": ink,
                     "axes.spines.right": False, "axes.spines.top": False, "axes.edgecolor": "#aec1b7"})
fig, (lines, bounds) = plt.subplots(1, 2, figsize=(13, 5.35))
fig.subplots_adjust(left=.15, right=.975, top=.72, bottom=.23, wspace=.43)
fig.text(.045, .905, "Working backward from the proof", fontsize=23, weight="bold")
fig.text(.046, .83, f"{sum(savings.values()):,} fewer source lines across five arguments", fontsize=12, color=gray)

lines.set_title("Net lines removed", loc="left", weight="bold", fontsize=13)
for y, (label, n) in enumerate(savings.items()):
    lines.barh(y, n, height=.50, color=teal)
    lines.text(n + 110, y, f"{n:,}", va="center", fontsize=10, weight="bold")
lines.set_yticks(range(len(savings)), list(savings))
lines.invert_yaxis()
lines.set_xlim(0, max(savings.values()) * 1.19)
lines.xaxis.set_major_formatter(FuncFormatter(lambda x, _: f"{x/1000:g}k" if x else "0"))
lines.set_axisbelow(True)
lines.grid(axis="x", alpha=.2)
lines.spines["left"].set_visible(False)
lines.tick_params(axis="y", length=0)

bounds.set_title("Prime-reciprocal lower bounds", loc="left", weight="bold", fontsize=13)
bounds.plot(starts, two_bins, color=teal, lw=2, label="Two weights")
bounds.plot(starts, one_bin, color=amber, lw=1.7, linestyle="--", label="One weight")
bounds.axhline(1, color=ink, lw=1, alpha=.65)
bounds.scatter([starts[i] for i in misses], [one_bin[i] for i in misses], s=18, color=amber, zorder=3)
bounds.set_xscale("log")
bounds.set_xticks([100, 500, 2000, 10000, 20000], ["100", "500", "2k", "10k", "20k"])
bounds.set_xlabel("Lower endpoint of each interval")
bounds.set_ylabel("Certified bound as a multiple of 1/20")
bounds.legend(frameon=False, loc="upper right")
bounds.grid(axis="y", alpha=.2)
fig.text(.046, .075, "One weight falls below the target on 7 of 57 intervals. Two weights certify all 57 in Lean.",
         fontsize=10, color=gray)
fig.savefig(root / "docs/proof-experiments.png", dpi=165)
