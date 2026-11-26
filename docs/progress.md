# Simplification checkpoints

| Verified source snapshot | Lean files | Physical lines | Lines removed since preceding snapshot | Cached Lean audit, mean |
|---|---:|---:|---:|---:|
| Original archive · `d016056c` | 175,187 | 17,374,215 | — | 28.1 s |
| First round · `453b6a38` | 165,081 | 16,641,514 | 732,701 | 29.6 s |
| Second round · `a177abad` | 164,103 | 16,523,168 | 118,346 | 27.6 s |
| Third round · `187baa68` | 162,544 | 16,402,970 | 120,198 | 25.5 s |

Three rounds removed **971,245 lines (5.59%)** from the original archive. The third removed 1,560 files and added one shared analytic lemma file. The retired files accounted for 120,051 lines. The edits and the new file saved another 147 lines on balance.

![Source size across Git commits, direct imports, and lines in three arguments](proof-progress.png)

## Verification time

![Source file counts, physical lines and cached audit time at four verified checkpoints](checkpoint-stats.png)

The audit column measures elapsed time for Lean 4.33.1 to load each checkpoint's compiled proofs, check the five public statements against explicit Mathlib types, trace their axioms and write its imported module list. Each checkpoint ran once to warm the filesystem cache. Two measured runs followed in opposite checkpoint orders, on the same machine with eight Lean threads. The timer covered `lean -j8 tools/Audit.lean` within the Lake environment, with `RH_AUDIT_MODULES` set. Each snapshot used the same audit source. All twelve runs produced the expected types, axiom lists and project module sets. [Individual run times](checkpoint-audits.csv) · [Audit source](../tools/Audit.lean)

The full independent con-leche comparisons took **9 min 05.8 s** for the original NDJSON export on 32 workers and **22 min 57.6 s** for the current compiled modules on 24 workers. Both times run through the final challenge check. Including the surrounding scripts, the original wall time was 9 min 56.8 s and the latest log spanned about 23 min 09 s. Different input formats, worker counts and concurrent work limit comparisons between them. The first two simplification rounds used incremental kernel replays of 9 and 51 modules. The approximate elapsed spans of the replay logs were **2 min 01 s**, **10 min 16 s** and, for round three's 554 modules, **15 min 53 s**. These measurements cover verification using prebuilt dependencies. The time for a clean build of the entire source tree is unknown. [Verification record](verification.txt)

## Third round

![Lines removed by theorem reuse and hypotheses needed by the two theta constructions](proof-reuse.png)

The arithmetic slope argument and the automorphic argument now share the **Jacquet–Shalika rigidity theorem**. That one substitution removes a 568-file branch. Five more substitutions share abelian de Rham cohomology, formal algebraisation, a lattice bound, strong approximation for the special unitary group and a covariance formula. Together they account for 105,134 lines in 1,363 disjoint files. To measure a substitution, change its import edges in the previous snapshot, follow the project imports from `Main`, and count the lines in files no longer reached. Both the old and shared module names are recorded for each measurement. With a Trailmark census of `dcb7956`, `python3 tools/measure_reuse.py dcb7956 /tmp/round2-census.jsonl docs/proof-reuse.csv` reproduces all six counts from Git. [Measurements by theorem](proof-reuse.csv) · [Measurement script](../tools/measure_reuse.py)

The local theta construction takes **20 fields, down from 53**. The unitary third-place construction takes **47, down from 60**. Seven helper proofs served only the discarded fields. Across the theta and window assembly, 40 other results can be stated without the `OpenLiteratureStatements` argument. The final construction reads local Langlands existence directly from that input. Lean rejected using the local-global row directly for `PairUAlt` or `CuspUAlt`. The paired statement also uses local Langlands existence, local converse and Langlands exhaustion. The cuspidal statement then uses Gelfand–Kazhdan duality. [Theta assembly](../src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/EveryCharacterOfLiteratureOfVWin.lean)

**Passing to the primitive character preserves zeros in the positive half-plane, away from the principal pole.** A removed Euler factor has the form `1 − χ(p) p⁻ˢ`. Its second term has norm at most `p^(−Re(s)) < 1`. The change-of-level formula therefore gives a single equivalence between vanishing at level `N` and at the conductor. Its forward implication moves a zero in the strip to the primitive character. Its contrapositive transfers nonvanishing back to level `N`. [Shared Euler-factor proof](../src/Development/AutomorphicArithmetic/CharacterBoxes/ConductorZeros.lean)

## Second round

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
| `d7aa202c`, `8e5785af` | Replace six independent derivations with existing proofs of the same statements. |
| `b8d62537` | Share the conductor-zero equivalence across both analytic deductions. |
| `d4552c30`, `472f47e` | Reduce the theta hypotheses and use the local Langlands input directly. |
| `187baa68` | Remove 1,560 modules outside the checked import closure. |

The chart counts physical lines, including blanks, comments and imports, in `src/**/*.lean`. The tracked curve counts the repository. The reachable curve counts each project module reachable from `Main` once. Its temporary peak at `c814e7e5` and `ad147601` shows the intermediate import graph before the downstream theta imports were restored. The table of verified snapshots gives the savings after those repairs. [Per-commit measurements](progress.csv)

## What was checked

Trailmark 0.9.1 indexed all 162,544 final source files, reporting 1,138,201 function-kind nodes and 4,974,616 edges, including syntax and containment edges. Its Lean grammar emitted diagnostics in 146,635 files. Each module's imports were checked against its source header and the set actually loaded by Lean. A separate index of 847,720 named project theorem types at the preceding checkpoint identified candidates for reuse. Lean elaborated each call with its replacement. [Theorem-type indexer](../tools/TheoremTypes.lean) · [Trailmark Lean frontend](https://github.com/trailofbits/trailmark/blob/7bc65b8d372675190bc821ad109d0b98a6a0f67d/docs/languages.md#lean-4)

Lean re-elaborated every changed module and retained caller up to `Main`. The three rounds rebuilt 9, 51 and 554 modules respectively. In the third round the kernel replayed 1,910 safe compiled declarations from the 554 rebuilt modules, and stock `leanchecker` replayed `Main`. The source builds were incremental, using the pinned Mathlib and preceding project cache for unchanged imports. All five explicit public statements passed on the normal Lake path with `propext`, `Classical.choice` and `Quot.sound`. [Verification output](verification.txt) · [Module list](replayed-modules.txt) · [Public-type audit](../tools/Audit.lean)

The independent con-leche checker then justified all five obligations of a separately compiled Mathlib-only challenge against the final compiled proofs. In verified mode it accepted 1,457,014 solution declaration records. A separate check of the conductor lemma accepted 54,921 records. The original archive had also passed an independent NDJSON comparison. The downloaded compiled project archive matched SHA-256 `953bab5386a7849527a11960f80a2fab427c49c637d6e94cc75788dd8f40196b`. [Independent specification](../tools/fixtures/Challenge.lean) · [Baseline compiled artifacts](https://huggingface.co/datasets/JackMcCarthy/riemann-hypothesis-build/tree/9036e64326acf4acfae159b96664e9708445c1d1)

## Repeating the measurements

From a built checkout, the following commands compare the source graph with Lean's environment and regenerate the charts.

```bash
uv run --with trailmark==0.9.1 python tools/trailmark_census.py src --workers 8 > /tmp/rh-census.jsonl
RH_AUDIT_MODULES=/tmp/rh-loaded.txt lake env lean tools/Audit.lean
python3 tools/proof_slice.py src /tmp/rh-census.jsonl --loaded /tmp/rh-loaded.txt
lake env lean --tstack=400000 --run tools/ReplayModules.lean docs/replayed-modules.txt
lake env python3 tools/check_challenge.py /path/to/con-leche --jobs 8
uv run --with matplotlib python tools/plot_progress.py
```

The full original sources and public auxiliary declarations remain available at `d016056c` on `main`. The simplified branch preserves the five flagship theorems and removes auxiliary modules and declarations outside their retained proof route.
