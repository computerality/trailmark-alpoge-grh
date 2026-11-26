# Reading the RH and Dirichlet GRH proofs

Start with [the five statements](src/Statements.lean) and [their proofs](src/Main.lean). All five follow from one arithmetic result. For every Dirichlet character, its L-function has no zero to the right of the critical line, with the principal character at its pole excluded. The public statements use Mathlib's zeta function and Dirichlet L-functions.

```mermaid
flowchart TD
  Row["Local-global compatibility for the Galois representations"] --> Window["Automorphic window"]
  Row --> Inputs["Local-global row and local Langlands input"]
  Window --> Bound["Nonvanishing for every character"]
  Inputs --> Theta["Theta matching and covolume estimate"]
  Theta --> Bound
  Bound --> Line["The real parts of two reflected zeros are at most ½ and sum to 1"]
  Primitive["Primitive functional equation"] --> Line
  Line --> Strip["Zeros in the strip for every character"]
  Euler["A character and its primitive character have the same zeros for Re(s) > 0, away from the pole"] --> Strip
  Euler --> Bound
  Line --> RH["Riemann hypothesis"]
  ModOne["Zeta at modulus one, with the trivial gamma zeros excluded"] --> RH
  classDef result fill:#007c7a,color:#fff,stroke:#005c5b
  class Bound,Strip,RH result
```

## The short analytic deductions

- **Shared reflection.** Suppose a primitive character has a zero at `s`, away from zero and one, and its gamma factor is nonzero there. The completed functional equation gives a zero of the inverse character at `1 − s`. Nonvanishing on the right bounds both real parts by ½. They sum to one, so each is ½. [Primitive reflection and the critical-line lemma](src/Formalism/GammaFactorNonvanishing/RhOfRight.lean)
- **For zeta**, take the character of modulus one. Zeta is nonzero at zero, and the remaining gamma zeros are precisely the negative even integers excluded in the statement of RH. This lets the shared argument cover every nontrivial zeta zero, including candidates outside the open strip. [Modulus-one specialization](src/Formalism/GammaFactorNonvanishing/RhOfRight.lean)
- **For an arbitrary character**, pass to its primitive character. Each removed Euler factor is nonzero for `0 < s.re` because the term subtracted from one has norm less than one. Inside the strip the primitive gamma factor is nonzero, so the same reflection applies. [Euler factors](src/Development/AutomorphicArithmetic/CharacterBoxes/ConductorZeros.lean) · [Zeros in the strip](src/Development/AutomorphicArithmetic/CharacterBoxes/ClaimStrip.lean)

## The arithmetic input

The short deductions above depend on a much longer proof of nonvanishing. These files follow the nonvanishing argument from its common input to the two estimates it needs.

| Question | Source |
|---|---|
| Where does the local-global compatibility input come from? | [Galois representations of the theta lift](src/Development/AutomorphicArithmetic/Foundations/GaloisRepresentations/IntegralStructures/RowSrc.lean) |
| How does the window reuse the theta hypotheses? | [The shared local, automorphic and cohomological inputs](src/Development/AutomorphicArithmetic/AutomorphicVarieties/ModularityArgument/ThresholdArguments/DenseThresholdCases/VwinOfRow.lean) |
| Where do matching, the covolume bound and the window meet? | [Final theorem of the theta assembly](src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/EveryCharacterOfLiteratureOfVWin.lean) and [the unconditional conclusion](src/Development/AutomorphicArithmetic/CharacterBoxes/MainConclusion.lean) |

The theta lift and the window now start from the same local-global row and local Langlands result. For the window, the local and cohomological fields pass straight through. The automorphic record supplies its rank-specific base change and the row. A separate complex multiplication record supplies the deformation and period results. [Shared input in the final argument](src/Development/AutomorphicArithmetic/CharacterBoxes/MainConclusion.lean)

The local theta construction uses 20 hypotheses and the unitary third-place construction uses 47. In the theta assembly, an explicit `O : OpenLiteratureStatements` marks the steps that use the supplied arithmetic input. The local Langlands existence statement is already a field of `O`. The cohomology, cycle-height and complex multiplication results can be read independently of it. [Theta assembly](src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/EveryCharacterOfLiteratureOfVWin.lean) · [Complex multiplication in the window](src/Development/AutomorphicArithmetic/AutomorphicVarieties/ModularityArgument/ThresholdArguments/DenseThresholdCases/VwinOfRow.lean)

Two intermediate proofs illustrate how the bounds are assembled.

- The evaluation and functional-row estimates hold above potentially different thresholds. Taking their maximum gives one grid on which both apply. The proof carries that grid and its extension through to the definite-side hypotheses. [Common grid for the theta estimates](src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/SiegelEisensteinSecondTermHypotheses.lean)
- A linear map that commutes with the compact group and has zero kernel on the chosen subspace preserves its lowest K-type. Injectivity follows by applying the kernel hypothesis to the difference of two vectors. The shared K-type transport lemma then gives the result for the image. The discrete-series existence and formal-degree arguments use the same Hilbert realization. [Lowest-weight proof](src/CompanionTheory/RealGroups/DiscreteSeries/DiscreteSeriesClassification/HilbertSpaceModels/HilbertLowestWeightOfInputs.lean)

## Verification

From a fresh checkout with the pinned Lean toolchain and Lake available, use the following commands.

```bash
lake exe cache get
lake build Main
lake env lean tools/Audit.lean
```

The audit checks the five public types against explicit Mathlib statements and prints their axiom dependencies. The simplification run rebuilt the affected modules from source against a checksum-verified baseline cache, replayed each of those modules with Lean's kernel, and compared the project modules that Lean actually loaded with Trailmark's import closure. [Verification details and progress](docs/progress.md)

To check the five statements independently with con-leche, run the command below after building `Main`. It compiles the challenge using Mathlib alone and asks the checker to justify its five axioms from the solution. [Challenge specification](tools/fixtures/Challenge.lean)

```bash
lake env python3 tools/check_challenge.py /path/to/con-leche --jobs 8
```

![Proof-size history, import counts and three shortened arguments](docs/proof-progress.png)
