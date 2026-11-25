import Development.AutomorphicArithmetic.CharacterBoxes.EveryCharacter
import Formalism.GammaFactorNonvanishing.RhOfRight

theorem UpperTheory.zeta_ne_zero_of_everyCharacter (h : UpperTheory.EveryCharacter) :
    ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0 := fun s hs hs1 => by
  simpa only [DirichletCharacter.LFunction_modOne_eq] using h 1 1 s hs (Or.inr hs1)

theorem UpperTheory.riemannHypothesis_of_everyCharacter (h : UpperTheory.EveryCharacter) :
    RiemannHypothesis :=
  Formalism.VW.rh_of_right (UpperTheory.zeta_ne_zero_of_everyCharacter h)
