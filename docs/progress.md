# Simplification checkpoints

| Verified source snapshot | Lean files | Physical lines | Lines removed since preceding snapshot |
|---|---:|---:|---:|
| Original archive · `d016056c` | 175,187 | 17,374,215 | — |
| First round · `453b6a38` | 165,081 | 16,641,514 | 732,701 |
| Second round · `a177abad` | 164,103 | 16,523,168 | 118,346 |

The two rounds removed **851,047 lines**, or **4.90%** of the original archive. The second round removed 978 files that contained 118,107 lines at the start of the round. Edits to the 11 retained files saved another 239 lines. All five public theorems check at the final snapshot.

![Source size across Git commits, direct imports, and lines in three arguments](proof-progress.png)

## Changes a reader can follow

| Argument | Before this round | After this round |
|---|---|---|
| Hilbert lowest weight | Two expanded transfer files and two copies of the lowest-weight proof, 7,815 lines altogether | One 248-line file specializes the existing equivariant K-type lemma. Discrete-series existence and formal degree now use the same Hilbert model. |
| Automorphic window inputs | Three files, 267 lines, assembled inputs that the theta argument also assembled | One 42-line file reuses the local, automorphic and Galois cohomology results. It names the stronger base-change and local-global fields and collects the complex multiplication inputs. |
| Heights and ampleness | 205 imports introduced a 215-line file proving three results | Four imports and 19 lines give the graph metric and the two very ample model arguments. |
| Definite-side theta grid | The proof repeatedly expanded the maximum of two cutoffs and the extension built from it | The proof names the common cutoff, the extension with origin, and the grid extension. Its imports fell from 35 to 9. |
| Patching and the window bound | The patching file imported 89 modules and packed most fields into five lines. The window bound nested four estimates in one expression. | Eleven imports supply the patching data, with one field per line. The bound names the four estimates before combining them. |

The three file-group comparisons count their named source files as of each snapshot. Shared prerequisite lemmas are counted in the repository total. [Proof reading guide](../README.md)

## Git history

| Source commits | Change |
|---|---|
| `ed9ec107`, `216237af` | Specialize at modulus one and use completed-zeta reflection. For Dirichlet characters, separate primitive reflection from removal of Euler factors. |
| `4b643e33`, `4c1712bf` | Reduce the character-to-RH bridge from 209 imports to two and name the local Langlands dependencies directly. |
| `343b1a66`, `bf5d474c`, `453b6a38` | Remove 139 forwarding theorems, expose the five public deduction paths, and prune 10,106 modules. |
| `1f06e82f`, `ad147601` | Share lowest-weight transfer and use one discrete-series realization for the formal degree. |
| `c814e7e5`, `74501ec8` | Narrow the theta and patching imports. Recompiling their callers identified four defining modules that the final theta assembly needed to import explicitly. |
| `53818160`, `4c3a022` | Name the four window estimates, drop a duplicate local-depth derivation, and narrow the height and crystalline comparison imports. |
| `ddf7642`, `a177abad` | Share the window inputs with theta and remove the 978 modules outside the resulting import closure. |

The chart counts physical lines, including blanks, comments and imports, in `src/**/*.lean`. The tracked curve counts the repository. The reachable curve counts each project module reachable from `Main` once. Its temporary peak at `c814e7e5` and `ad147601` shows the intermediate import graph before the downstream theta imports were restored. The table of verified snapshots gives the savings after those repairs. [Per-commit measurements](progress.csv)

## What was checked

Trailmark 0.9.1 parsed every file in the original archive and every file in the final checkout. Its final index contains 1,146,364 function-kind nodes and 5,008,316 edges, including syntax and containment edges. The Lean grammar reported diagnostics in 148,099 final files. We validated every module's import list against its source header and used Lean's identifier references to locate the defining modules. Lean settled which dependencies a proposed edit could remove. [Trailmark Lean frontend](https://github.com/trailofbits/trailmark/blob/7bc65b8d372675190bc821ad109d0b98a6a0f67d/docs/languages.md#lean-4)

Lean 4.33.1 re-elaborated the changed files and every retained caller up to `Main` in dependency order. The first round rebuilt nine modules. The second rebuilt 51 against the preceding verified cache and replayed each with `leanchecker`. In both rounds the set of project modules Lean loaded agreed exactly with the source graph. The final audit ran with the discarded compiled files outside the import path. All five explicit statements checked, each with `propext`, `Classical.choice` and `Quot.sound`. [Source checks, kernel replays and axiom output](verification.txt) · [Audit source](../tools/Audit.lean)

These source rebuilds were incremental. Unchanged dependencies came from the pinned Mathlib build and the verified project cache. The downloaded project archive matched SHA-256 `953bab5386a7849527a11960f80a2fab427c49c637d6e94cc75788dd8f40196b`. The independent full-export check with con-leche was performed on the original archive. [Baseline compiled artifacts](https://huggingface.co/datasets/JackMcCarthy/riemann-hypothesis-build/tree/9036e64326acf4acfae159b96664e9708445c1d1)

## Repeating the measurements

From a built checkout, the following commands compare the source graph with the modules in Lean's environment and regenerate the chart.

```bash
uv run --with trailmark==0.9.1 python tools/trailmark_census.py src --workers 8 > /tmp/rh-census.jsonl
RH_AUDIT_MODULES=/tmp/rh-loaded.txt lake env lean tools/Audit.lean
python3 tools/proof_slice.py src /tmp/rh-census.jsonl --loaded /tmp/rh-loaded.txt
uv run --with matplotlib python tools/plot_progress.py
```

The full original sources and public auxiliary declarations remain available at `d016056c` on `main`. The simplified branch preserves the five flagship theorems and removes auxiliary modules and declarations outside their retained proof route.
