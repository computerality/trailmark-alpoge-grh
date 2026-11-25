# Reading the RH and Dirichlet GRH proofs

Start with [the five statements](src/Statements.lean) and [their proofs](src/Main.lean). All five follow from one arithmetic result. For every Dirichlet character, its L-function has no zero to the right of the critical line, with the principal character at its pole excluded. The public statements use Mathlib's zeta function and Dirichlet L-functions.

```mermaid
flowchart TD
  Row["Local-global compatibility for the Galois representations"] --> Window["Automorphic window"]
  Row --> Inputs["Local-global row and local Langlands input"]
  Window --> Bound["Nonvanishing for every character"]
  Inputs --> Theta["Theta matching and covolume estimate"]
  Theta --> Bound
  Bound --> Primitive["Primitive functional equation"]
  Primitive --> Strip["Zeros in the strip for every character"]
  Euler["Missing Euler factors are nonzero"] --> Strip
  Bound --> ModOne["Modulus one gives zeta nonvanishing"]
  ModOne --> RH["Completed-zeta symmetry gives RH"]
  classDef result fill:#007c7a,color:#fff,stroke:#005c5b
  class Bound,Strip,RH result
```

## The short analytic deductions

- **For zeta**, specialize the nonvanishing bound to the unique character of modulus one. A nontrivial zero to the left of the line is a zero of completed zeta because its gamma factor is nonzero. The functional equation reflects that zero to the right, contradicting nonvanishing. A zero already on the right contradicts the same bound directly. [Completed-zeta reflection](src/Formalism/GammaFactorNonvanishing/RhOfRight.lean)
- **For a primitive character**, a zero on the left of the critical line inside the strip reflects to a zero of the inverse character on the right. For an arbitrary character, descend to its primitive character. The removed Euler factors cannot vanish there because the norm of the term subtracted from one is strictly below one. [Conductor reduction and reflection](src/Development/AutomorphicArithmetic/CharacterBoxes/ClaimStrip.lean)

## The arithmetic input

The short deductions above depend on a much longer proof of nonvanishing. These files follow the nonvanishing argument from its common input to the two estimates it needs.

| Question | Source |
|---|---|
| Where does the local-global compatibility input come from? | [Galois representations of the theta lift](src/Development/AutomorphicArithmetic/Foundations/GaloisRepresentations/IntegralStructures/RowSrc.lean) |
| How does the window reuse the theta hypotheses? | [The shared local, automorphic and cohomological inputs](src/Development/AutomorphicArithmetic/AutomorphicVarieties/ModularityArgument/ThresholdArguments/DenseThresholdCases/VwinOfRow.lean) |
| Where do matching, the covolume bound and the window meet? | [Final theorem of the theta assembly](src/Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/EveryCharacterOfLiteratureOfVWin.lean) and [the unconditional conclusion](src/Development/AutomorphicArithmetic/CharacterBoxes/MainConclusion.lean) |

The theta lift and the window now start from the same local-global row and local Langlands result. For the window, the local and cohomological fields pass straight through. The automorphic record supplies its rank-specific base change and the row. A separate complex multiplication record supplies the deformation and period results. [Shared input in the final argument](src/Development/AutomorphicArithmetic/CharacterBoxes/MainConclusion.lean)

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

![Proof-size history, import counts and three shortened arguments](docs/proof-progress.png)
