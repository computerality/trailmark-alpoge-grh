# Simplification checkpoints

The original archive has 17,374,215 physical lines in 175,187 Lean source files. The simplified branch has 16,641,514 lines in 165,081 files. Most of the 732,701-line reduction comes from removing 10,106 modules after Lean confirmed that the five theorems do not import them. Rewriting the retained files accounts for the remaining 757 lines. The bulk of the arithmetic argument still lies beneath the nonvanishing theorem.

![Repository and import history](proof-progress.png)

| Checkpoint | Commit | Change | Net source lines saved in this pass |
|---|---|---|---:|
| 0 | `d016056c` | Original archive | 0 |
| 1 | `ed9ec107` | Derive RH from completed-zeta symmetry and specialize at modulus one | 57 |
| 2 | `216237af` | Isolate the primitive-character reflection and the descent to the conductor | 0 |
| 3 | `4b643e33` | Reduce the character-to-RH bridge from 209 imports to 2 | 221 |
| 4 | `4c1712bf` | Import the defining modules for the local Langlands assembly | 157 |
| 5 | `343b1a66` | Remove 139 forwarding theorems and a duplicate local-global hypothesis | 330 |
| 6 | `bf5d474c` | Show the dependencies among all five headline theorems in Main | −8 |
| 7 | `453b6a38` | Remove modules outside the verified import closure | 731,944 |

Physical line counts include comments, import statements and blank lines in `src/**/*.lean`. Each module counts once, even when several proofs import it. The two curves measure the tracked sources and the subset reachable from `Main`. [Per-commit measurements](progress.csv)

## Where readability improved

- The every-character-to-RH module shrank from **231 to 10 lines**. Its two lemmas now read in the same order as the mathematical deduction. Specialize the character bound to modulus one, then apply zeta reflection.
- The theta assembly shrank from **814 to 483 lines**. It now applies the underlying theorems directly where forwarding lemmas used to accept an unused hypothesis. Its last theorem names the theta matching and covolume inputs. The local-global row, previously supplied twice, appears once in its input structure.
- The public entry point grew from **12 to 20 lines**. It now shows which conclusion uses primitive reflection and which uses the modulus-one specialization. The explicit zeta statement follows from Mathlib's RH by definitional equality. [Proof reading guide](../README.md)

## What was checked

Trailmark 0.9.1 parsed every original file individually. A separate directory-mode run examined the 37 files in `CharacterBoxes` together. The per-file run indexed 1,191,567 function-kind nodes and 5,214,062 edges. These counts include syntax and containment edges. Trailmark reported grammar diagnostics in 158,669 original files, so its proof-body references alone would be insufficient evidence for deletion. Its import lists agreed with the source headers file by file. A fresh post-pruning census measured all 165,081 retained modules and found zero outside the closure of `Main`. The two large assembly files also used the original Lean reference indexes to identify the defining modules for their constants. [Trailmark Lean frontend](https://github.com/trailofbits/trailmark/blob/7bc65b8d372675190bc821ad109d0b98a6a0f67d/docs/languages.md#lean-4)

Lean 4.33.1 re-elaborated the nine affected modules reachable from `Main` in dependency order, after invalidating their compiled outputs. For unchanged dependencies the run used the pinned Mathlib cache and Jack McCarthy's published project cache. The downloaded archive matched SHA-256 `953bab5386a7849527a11960f80a2fab427c49c637d6e94cc75788dd8f40196b`. This was an incremental source check. The earlier independent full-export check applied to the original proof. [Baseline compiled artifacts](https://huggingface.co/datasets/JackMcCarthy/riemann-hypothesis-build/tree/9036e64326acf4acfae159b96664e9708445c1d1)

Lean's kernel replayed all nine rebuilt modules with `leanchecker`. The set of 165,081 project modules in Lean's loaded environment matched the graph traversal exactly. The final audit also ran with the removed modules' compiled files outside the search path. All five explicit theorem types checked, and each depended only on `propext`, `Classical.choice` and `Quot.sound`. [Kernel replay and axiom output](verification.txt) · [Audit source](../tools/Audit.lean)

## Repeating the measurements

Run these commands from the repository root. The census is newline-delimited JSON with one record per source module. The slice report checks every import list against the current source before counting the modules reachable from `Main`.

```bash
uv run --with trailmark==0.9.1 python tools/trailmark_census.py src --workers 8 > /tmp/rh-census.jsonl
python3 tools/proof_slice.py src /tmp/rh-census.jsonl
uv run --with matplotlib python tools/plot_progress.py
```

The original source and auxiliary modules are available at `d016056` on `main`. The simplified branch preserves the five flagship statements and removes some helper declarations and modules that were public in the archive.
