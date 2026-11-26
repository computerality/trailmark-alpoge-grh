import Development.AutomorphicArithmetic.CharacterBoxes.ConductorZeros
import Development.AutomorphicArithmetic.CharacterBoxes.HalfPlane
import Formalism.GammaFactorNonvanishing.RhOfRight

open Complex

namespace Claim

theorem gamma_ne_zero {M : ℕ} [NeZero M] (φ : DirichletCharacter ℂ M) {t : ℂ} (ht : 0 < t.re) :
    DirichletCharacter.gammaFactor φ t ≠ 0 := by
  rcases φ.even_or_odd with hφ | hφ
  · rw [hφ.gammaFactor_def]; exact Complex.Gammaℝ_ne_zero_of_re_pos ht
  · rw [hφ.gammaFactor_def]
    exact Complex.Gammaℝ_ne_zero_of_re_pos (by rw [Complex.add_re, Complex.one_re]; linarith)

theorem prim_reflect {M : ℕ} [NeZero M] (ψ : DirichletCharacter ℂ M) (hψ : ψ.IsPrimitive) {s : ℂ}
    (hs0 : 0 < s.re) (hs1 : s.re < 1) (h : DirichletCharacter.LFunction ψ s = 0) :
    DirichletCharacter.LFunction ψ⁻¹ (1 - s) = 0 :=
  hψ.LFunction_one_sub_eq_zero (fun e => by simp [e] at hs0) (fun e => by simp [e] at hs1)
    (gamma_ne_zero ψ hs0) h

theorem strip (h : HalfPlane) : Strip := by
  intro N _ χ s hs0 hs1 hz
  have : NeZero χ.conductor := ⟨χ.conductor_ne_zero⟩
  have hs : s ≠ 1 := fun e => by simp [e] at hs1
  have hprim := (χ.LFunction_eq_zero_iff_primitiveCharacter hs0 (Or.inr hs)).mp hz
  exact χ.primitiveCharacter_isPrimitive.re_eq_half_of_zero
    (fun φ z hr h1 => h _ φ z hr (.inr h1)) (fun e => by simp [e] at hs0) hs
    (gamma_ne_zero _ hs0) hprim

theorem zeta (h : HalfPlane) : Zeta :=
  Formalism.VW.rh_of_right fun s hs hs1 => by
    simpa only [DirichletCharacter.LFunction_modOne_eq] using h 1 1 s hs (Or.inr hs1)

theorem zeta_iff : Zeta ↔ RiemannHypothesis := Iff.rfl

end Claim
