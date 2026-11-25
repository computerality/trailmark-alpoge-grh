import Development.AutomorphicArithmetic.CharacterBoxes.HalfPlane
import Formalism.GammaFactorNonvanishing.RhOfRight

open Complex

namespace Claim

theorem factor_ne_zero {M : ℕ} (ψ : DirichletCharacter ℂ M) {s : ℂ} (hs : 0 < s.re) (p : ℕ)
    (hp : p.Prime) : (1 : ℂ) - ψ p * (p : ℂ) ^ (-s) ≠ 0 := by
  -- The term subtracted from 1 has norm at most p^(-Re s), strictly below 1.
  have hsmall : ‖ψ p * (p : ℂ) ^ (-s)‖ < 1 := by
    rw [norm_mul]
    apply mul_lt_one_of_nonneg_of_lt_one_right (ψ.norm_le_one _) (norm_nonneg _)
    rw [Complex.norm_natCast_cpow_of_pos hp.pos, Complex.neg_re]
    exact Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hp.one_lt) (neg_lt_zero.mpr hs)
  intro h
  rw [← sub_eq_zero.mp h, norm_one] at hsmall
  exact hsmall.false

theorem prim_zero {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) [NeZero χ.conductor] {s : ℂ}
    (hs0 : 0 < s.re) (hs1 : s.re < 1) (h : DirichletCharacter.LFunction χ s = 0) :
    DirichletCharacter.LFunction χ.primitiveCharacter s = 0 := by
  have hs : s ≠ 1 := fun e => by rw [e, Complex.one_re] at hs1; exact lt_irrefl _ hs1
  have key := DirichletCharacter.LFunction_changeLevel χ.conductor_dvd_level
    χ.primitiveCharacter (Or.inr hs)
  rw [χ.changeLevel_primitiveCharacter, h] at key
  rcases mul_eq_zero.mp key.symm with h' | h'
  · exact h'
  · obtain ⟨p, hp, hp0⟩ := Finset.prod_eq_zero_iff.mp h'
    exact absurd hp0 (factor_ne_zero _ hs0 p (Nat.prime_of_mem_primeFactors hp))

theorem gamma_ne_zero {M : ℕ} [NeZero M] (φ : DirichletCharacter ℂ M) {t : ℂ} (ht : 0 < t.re) :
    DirichletCharacter.gammaFactor φ t ≠ 0 := by
  rcases φ.even_or_odd with hφ | hφ
  · rw [hφ.gammaFactor_def]; exact Complex.Gammaℝ_ne_zero_of_re_pos ht
  · rw [hφ.gammaFactor_def]
    exact Complex.Gammaℝ_ne_zero_of_re_pos (by rw [Complex.add_re, Complex.one_re]; linarith)

theorem prim_reflect {M : ℕ} [NeZero M] (ψ : DirichletCharacter ℂ M) (hψ : ψ.IsPrimitive) {s : ℂ}
    (hs0 : 0 < s.re) (hs1 : s.re < 1) (h : DirichletCharacter.LFunction ψ s = 0) :
    DirichletCharacter.LFunction ψ⁻¹ (1 - s) = 0 := by
  have hs0' : s ≠ 0 := fun e => by rw [e, Complex.zero_re] at hs0; exact lt_irrefl _ hs0
  have ht0 : 0 < (1 - s).re := by rw [Complex.sub_re, Complex.one_re]; linarith
  have ht0' : 1 - s ≠ 0 := fun e => by rw [e, Complex.zero_re] at ht0; exact lt_irrefl _ ht0
  have hc : DirichletCharacter.completedLFunction ψ s = 0 := by
    rw [DirichletCharacter.LFunction_eq_completed_div_gammaFactor ψ s (Or.inl hs0'),
      div_eq_zero_iff] at h
    exact h.resolve_right (gamma_ne_zero ψ hs0)
  have hψ' : (ψ⁻¹).IsPrimitive := by
    rw [DirichletCharacter.isPrimitive_def, DirichletCharacter.conductor_inv]; exact hψ
  have fe := hψ'.completedLFunction_one_sub s
  rw [inv_inv, hc, mul_zero] at fe
  rw [DirichletCharacter.LFunction_eq_completed_div_gammaFactor ψ⁻¹ (1 - s) (Or.inl ht0'), fe,
    zero_div]

/-- A primitive zero left of the line reflects to a forbidden zero on the right. -/
private theorem primitive_zero_on_line (h : HalfPlane) {M : ℕ} [NeZero M]
    (ψ : DirichletCharacter ℂ M) (hψ : ψ.IsPrimitive) {s : ℂ}
    (hs0 : 0 < s.re) (hs1 : s.re < 1) (hz : DirichletCharacter.LFunction ψ s = 0) :
    s.re = 1 / 2 := by
  have hs : s ≠ 1 := fun e => by simp [e] at hs1
  rcases lt_trichotomy s.re (1 / 2) with hleft | hon | hright
  · have hs0' : s ≠ 0 := fun e => by simp [e] at hs0
    have hreflected := prim_reflect ψ hψ hs0 hs1 hz
    exact absurd hreflected (h M ψ⁻¹ (1 - s) (by rw [sub_re, one_re]; linarith)
      (Or.inr fun e => hs0' (sub_eq_self.mp e)))
  · exact hon
  · exact absurd hz (h M ψ s hright (Or.inr hs))

theorem strip (h : HalfPlane) : Strip := by
  intro N _ χ s hs0 hs1 hz
  have : NeZero χ.conductor := ⟨χ.conductor_ne_zero⟩
  exact primitive_zero_on_line h χ.primitiveCharacter χ.primitiveCharacter_isPrimitive
    hs0 hs1 (prim_zero χ hs0 hs1 hz)

theorem zeta (h : HalfPlane) : Zeta :=
  Formalism.VW.rh_of_right fun s hs hs1 => by
    simpa only [DirichletCharacter.LFunction_modOne_eq] using h 1 1 s hs (Or.inr hs1)

theorem zeta_iff : Zeta ↔ RiemannHypothesis := Iff.rfl

end Claim
