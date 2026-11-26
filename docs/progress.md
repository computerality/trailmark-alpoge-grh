# Simplification checkpoints

| Verified source snapshot | Lean files | Physical lines | Lines removed since preceding snapshot | Cached Lean audit, mean |
|---|---:|---:|---:|---:|
| Original archive · `d016056c` | 175,187 | 17,374,215 | — | 28.1 s |
| First round · `453b6a38` | 165,081 | 16,641,514 | 732,701 | 29.6 s |
| Second round · `a177abad` | 164,103 | 16,523,168 | 118,346 | 27.6 s |
| Third round · `187baa68` | 162,544 | 16,402,970 | 120,198 | 25.5 s |
| Fourth round · `6ec153b3` | 162,542 | 16,383,078 | 19,892 | 33.3 s |
| Rounds five through seven · `5ef070dc` | 161,590 | 16,291,089 | 91,989 | 35.4 s |

Across seven passes the project shed **1,083,126 physical Lean lines (6.23%)** and **13,597 files**. The latest three passes removed 91,989 lines. The 952 retired files occupied 92,062 lines at the preceding checkpoint. The retained files gained 73 lines as the mathematical arguments and their imports became explicit.

![Source size across Git commits, direct imports, and lines in three arguments](proof-progress.png)

## Verification time

![Source file counts, physical lines and cached audit time at six verified checkpoints](checkpoint-stats.png)

The audit column measures elapsed time for Lean 4.33.1 to load each checkpoint's compiled proofs, check the five public statements against explicit Mathlib types, trace their axioms and write its imported module list. Each checkpoint ran once to warm the filesystem cache and twice for measurement on the same machine with eight Lean threads. The first four snapshots ran in opposite orders. Round four was originally measured separately after its independent check. The latest checkpoint uses its two measured runs from the paired comparison below. The timer covered `lean -j8 tools/Audit.lean` within the Lake environment, with `RH_AUDIT_MODULES` set. Each snapshot used the same audit source. The runs produced the expected types, axiom lists and project module sets. [Individual run times](checkpoint-audits.csv) · [Audit source](../tools/Audit.lean)

A paired repeat timed rounds three and four in the same session after warming both caches. In previous–current–current–previous order, the means were **34.7 s for round three** and **34.1 s for round four**. The graph shows these as open diamonds. A second session timed round four and round seven in the same order with a warmup for each. The means were **34.0 s** and **35.4 s**, respectively. Open squares mark this pair. Both module inventories and all five axiom reports matched at every run. [Individual timings](checkpoint-audits.csv)

The independent con-leche checker took **9 min 05.8 s** for the original NDJSON export on 32 workers, **22 min 57.6 s** for round three's compiled modules on 24 workers, **22 min 03.0 s** for round four's compiled modules on 28 workers, and **24 min 34.7 s** for round seven on 28 workers. These are elapsed times through the final challenge check. The input formats, worker counts and concurrent kernel replays differ. The clean-build time for the full repository is unknown. [Verification record](verification.txt)

## Rounds five through seven

![Lines saved by pass and the size of three cohomology arguments before and after rewriting](proof-rounds.png)

| Pass | Files reachable from Main | Physical lines reachable | Net lines removed |
|---|---:|---:|---:|
| Precise imports · `9a9dec1a` | 161,986 | 16,332,437 | 50,641 |
| Three cohomology proofs · `5630c6f6` | 161,981 | 16,329,571 | 2,866 |
| Nine shared theorems and their callers · `5ef070dc` | 161,590 | 16,291,089 | 38,482 |

**Precise imports.** Trailmark identified branches with no explicitly referenced declaration in their downstream callers. Inspecting the previous kernel terms exposed one essential dependency. Both the flag mean-count formula and the off-diagonal estimate obtain a measure limit through an inferred `Fact` instance. After checking both callers, the final proof keeps its original instance provider. Fifteen other branches could be bypassed by importing the arithmetic or geometric statements their callers actually use. [Kernel dependency inspector](../tools/ImportProviders.lean)

**Three cohomology arguments.** Subtract a coboundary that agrees with the cocycle at a generator. The cocycle law makes the difference's zero set a subgroup. Continuity makes it closed, compactness makes its character image closed, and density of the generator's powers forces agreement everywhere. For finite cohomology, cyclic modules give the base case and the cohomology exact sequence gives the extension step. For lattice cocycles, the powers of a scalar ϖ give a neighborhood basis. Reduction modulo ϖ is locally constant, and a cocycle in its kernel can be divided by ϖ pointwise. The three dedicated expanded files and two auxiliary modules leave the proof graph. [Coboundary of a generator](../src/Development/AutomorphicArithmetic/AutomorphicVarieties/GaloisLibrary/KummerTheory/CobOfGen.lean) · [Induction through short exact sequences](../src/GroundTheory/ProfiniteCohomology/RestrictedRamification/Finite.lean) · [Lattice cocycles](../src/Development/AutomorphicSpectrum/Proofs/NonGaloisProofs/T2SpaceOfLatticeNhdsBasis.lean)

**Nine shared theorems.** The rank computation for the lattice needs only the sum of conjugate multiplicities. Three imports in the divisor construction still pulled in the full height-bound development. Removing them saved another 5,481 lines after Lean checked all three callers. Other callers now share the matching monomial, the unique rational place over a prime, segment representations, inert doubling integrals, the complex Chern degree, definite base change, CM integrality, and the real metaplectic representation. [Conjugate multiplicities](../src/Development/AbelianVarietyTheory/Proofs/DivisorProofs/MultAddMultConj.lean) · [Rational prime ideals](../src/Development/AbelianVarietyTheory/Proofs/FoundationProofs/IdealEqComap.lean)

## Fourth round

![Net lines removed by mathematical argument and prime-reciprocal estimates across 57 intervals](proof-experiments.png)

Pólya suggests working backward from the conclusion and looking for an analogous problem. The five public statements led to a shared symmetry argument. Looking at what the arithmetic callers actually needed exposed two group-action arguments and a quotient-module calculation. [George Pólya, *How to Solve It*](https://press.princeton.edu/books/paperback/9780691164076/how-to-solve-it)

| Argument | What changed | Net source lines saved |
|---|---|---:|
| Product-fixed vectors | A product subgroup fixes a vector exactly when each coordinate fixes it. Apply Mathlib's product-subgroup criterion to the stabilizer of that vector. The main module shrank from 8,029 lines to 18. | 8,013 |
| Integral adeles | The global integral-order construction uses the existing multiplication theorem on integral pure tensors. Lean identifies the two presentations of the additive closure. | 4,969 |
| Hecke double cosets | The indicator depends only on the class of the group element in the double quotient. The identity map gives the general linear case. Subgroup inclusion gives the unitary case. Eight left and right invariance theorems specialize this one argument. | 4,465 |
| Free coordinates modulo an ideal | Reduce each coordinate, identify the kernel and apply the first isomorphism theorem. The file shrank from 2,516 lines to 76. | 2,444 |
| Zeta and primitive Dirichlet zeros | A zero with nonzero gamma factor, away from zero and one, reflects to a zero of the inverse character. The two real parts sum to one and right-half-plane nonvanishing bounds each by ½. The modulus-one specialization covers nontrivial zeta zeros, including candidates outside the open strip. | 1 |

Lean matched all 142 previous named public declarations in the eleven edited, retained source files using expression equality. [Interface comparison](../tools/CompareInterfaces.lean)

For the two patching statements, Lean accepted the old proofs at the new short types and the new proofs at the original expanded types. [Product stabilizer](../src/Development/AutomorphicArithmetic/IntegralCasts/CapelliIdentities/FixPiIff.lean) · [Free quotient](../src/Development/AutomorphicArithmetic/IntegralCasts/CapelliIdentities/FreeModuleQuotient.lean) · [Double-coset argument](../src/Development/AutomorphicSpectrum/Proofs/BlockDecomposition/IwahoriDoubleCoset.lean) · [Primitive reflection](../src/Formalism/GammaFactorNonvanishing/RhOfRight.lean)

**A guess that Lean could test.** The finite prime estimate needs a reciprocal sum of at least 1/20 for every integer from 100 through 19,999. Crediting every eligible prime with 1/a falls short on seven of 57 intervals. At a = 11,153 there are 550 eligible primes and the estimate needs 558. Giving primes up to 3a/4 a weight of 4/(3a) and the others 1/a certifies all 57 intervals. The experimental theorem proves the full finite bound using the existing primality test and interval-soundness lemma. Both formulas had two single-threaded Lean runs with the same imports during rebuilding, in original–alternative–alternative–original order. The original three certificates took 24.217 and 22.397 seconds, and the two-weight certificates took 24.358 and 24.574 seconds. The production path uses the original certificates. The alternative and its one-weight counterexample have their own kernel replay. [Two-weight proof](../tools/experiments/PrimeIntervalWeights.lean)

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
| `09e103e4`, `7a03eabf` | Replace expanded patching proofs and share the double-coset and integral-adele arguments. |
| `3ec89d71`, `ef3d6026` | Use one primitive reflection argument in both analytic deductions and apply the patching lemmas directly. |
| `5555597a`, `6ec153b3` | Check the alternate prime certificate and retire three unused arithmetic modules. |
| `9a9dec1a`, `5630c6f6` | Narrow arithmetic and geometric imports and write three cohomology arguments directly. |
| `1d4e2f5d`, `9e3ca50c`, `5ef070dc` | Share nine results and retire 952 modules outside the kernel-checked import graph. |

The chart counts physical lines, including blanks, comments and imports, in `src/**/*.lean`. The tracked curve counts the repository. The reachable curve counts each project module reachable from `Main` once. Its temporary peak at `c814e7e5` and `ad147601` shows the intermediate import graph before the downstream theta imports were restored. The table of verified snapshots gives the savings after those repairs. [Per-commit measurements](progress.csv)

## What was checked

Trailmark 0.9.1 indexed the 161,590 final source files with 1,130,738 function-kind nodes, 4,934,029 edges and grammar diagnostics in 145,765 files. It indexed all 162,542 fourth-round source files, recording 1,138,103 function-kind nodes, 4,968,958 edges and syntax diagnostics in 146,633 files. In round three it indexed 162,544 files, reporting 1,138,201 function-kind nodes and 4,974,616 edges, including syntax and containment edges. Its Lean grammar emitted diagnostics in 146,635 files. Each module's imports were checked against its source header and the set actually loaded by Lean. A separate index of 847,720 named project theorem types at the preceding checkpoint identified candidates for reuse. Lean elaborated each call with its replacement. [Theorem-type indexer](../tools/TheoremTypes.lean) · [Trailmark Lean frontend](https://github.com/trailofbits/trailmark/blob/7bc65b8d372675190bc821ad109d0b98a6a0f67d/docs/languages.md#lean-4)

Lean re-elaborated every changed module and retained caller up to `Main`. The latest three passes jointly rebuilt 945 modules, replayed 6,151 safe declarations and matched 335 previous named public declarations in 51 retained, edited files. The first four rounds rebuilt 9, 51, 554 and 421 modules respectively. Round four replayed 2,893 safe declarations from those 421 modules. In the third round the kernel replayed 1,910 safe compiled declarations from the 554 rebuilt modules, and stock `leanchecker` replayed `Main`. The source builds were incremental, using the pinned Mathlib and preceding project cache for unchanged imports. All five explicit public statements passed on the normal Lake path with `propext`, `Classical.choice` and `Quot.sound`. [Verification output](verification.txt) · [Module list](replayed-modules.txt) · [Public-type audit](../tools/Audit.lean)

The independent con-leche checker then justified all five obligations of a separately compiled Mathlib-only challenge against the final compiled proofs. In verified mode it accepted 1,457,014 solution declaration records in round three, 1,456,949 in round four and 1,455,145 in round seven. A separate round-three check of the conductor lemma accepted 54,921 records. The original archive had also passed an independent NDJSON comparison. The downloaded compiled project archive matched SHA-256 `953bab5386a7849527a11960f80a2fab427c49c637d6e94cc75788dd8f40196b`. [Independent specification](../tools/fixtures/Challenge.lean) · [Baseline compiled artifacts](https://huggingface.co/datasets/JackMcCarthy/riemann-hypothesis-build/tree/9036e64326acf4acfae159b96664e9708445c1d1)

## Repeating the measurements

From a built checkout, the following commands compare the source graph with Lean's environment and regenerate the charts.

```bash
uv run --with trailmark==0.9.1 python tools/trailmark_census.py src --workers 8 > /tmp/rh-census.jsonl
RH_AUDIT_MODULES=/tmp/rh-loaded.txt lake env lean tools/Audit.lean
python3 tools/proof_slice.py src /tmp/rh-census.jsonl --loaded /tmp/rh-loaded.txt
lake env lean --tstack=400000 --run tools/ReplayModules.lean docs/replayed-modules.txt
lake env python3 tools/check_challenge.py /path/to/con-leche --jobs 8
uv run --with matplotlib python tools/plot_progress.py
uv run --with matplotlib python tools/plot_proof_rounds.py
uv run --with matplotlib python tools/plot_proof_experiments.py 187baa68 6ec153b3
lake env lean --tstack=400000 -DmaxHeartbeats=4000000 tools/experiments/PrimeIntervalWeights.lean
```

The full original sources and public auxiliary declarations remain available at `d016056c` on `main`. The simplified branch preserves the five flagship theorems and removes auxiliary modules and declarations outside their retained proof route.
