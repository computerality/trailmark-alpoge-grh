import Mathlib

open Complex DirichletCharacter

namespace DirichletCharacter.IsPrimitive

variable {M : ℕ} [NeZero M] {χ : DirichletCharacter ℂ M} {s : ℂ}

/-- Away from the exceptional points, a zero with nonzero gamma factor reflects
to a zero of the inverse character, for arbitrary real part. -/
theorem LFunction_one_sub_eq_zero (hχ : χ.IsPrimitive) (hs0 : s ≠ 0) (hs1 : s ≠ 1)
    (hΓ : gammaFactor χ s ≠ 0) (hz : LFunction χ s = 0) : LFunction χ⁻¹ (1 - s) = 0 := by
  rw [LFunction_eq_completed_div_gammaFactor χ s (.inl hs0), div_eq_zero_iff] at hz
  have hInv : (χ⁻¹).IsPrimitive := by
    rwa [isPrimitive_def, conductor_inv]
  rw [LFunction_eq_completed_div_gammaFactor _ _ (.inl (sub_ne_zero.mpr hs1.symm)),
    hInv.completedLFunction_one_sub, inv_inv, hz.resolve_right hΓ, mul_zero, zero_div]

/-- Both zeros have real part at most one half, and their real parts sum to one. -/
theorem re_eq_half_of_zero (hχ : χ.IsPrimitive)
    (right : ∀ (φ : DirichletCharacter ℂ M) (z : ℂ), 1 / 2 < z.re → z ≠ 1 → LFunction φ z ≠ 0)
    (hs0 : s ≠ 0) (hs1 : s ≠ 1) (hΓ : gammaFactor χ s ≠ 0) (hz : LFunction χ s = 0) :
    s.re = 1 / 2 := by
  have upper (φ : DirichletCharacter ℂ M) {z : ℂ} (h1 : z ≠ 1) (h : LFunction φ z = 0) :
      z.re ≤ 1 / 2 := le_of_not_gt fun hr => right φ z hr h1 h
  have hs := upper χ hs1 hz
  have ht := upper χ⁻¹ (fun e => hs0 (sub_eq_self.mp e)) (hχ.LFunction_one_sub_eq_zero hs0 hs1 hΓ hz)
  rw [sub_re, one_re] at ht
  linarith

end DirichletCharacter.IsPrimitive

/-- Zeta is the primitive character of modulus one. Its exceptional gamma zeros are
zero and the negative even integers. -/
theorem Formalism.VW.rh_of_right
    (hz : ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0) : RiemannHypothesis := by
  intro s hs htriv hs1
  have hs0 : s ≠ 0 := by rintro rfl; rw [riemannZeta_zero] at hs; norm_num at hs
  apply (isPrimitive_one_level_one (R := ℂ)).re_eq_half_of_zero
    (fun _ z hr h1 => by simpa only [LFunction_modOne_eq] using hz z hr h1) hs0 hs1 ?_
    (by simpa only [LFunction_modOne_eq] using hs)
  have even : (1 : DirichletCharacter ℂ 1).Even := by
    rw [DirichletCharacter.Even, Subsingleton.elim (-1 : ZMod 1) 1, map_one]
  rw [even.gammaFactor_def]
  intro hΓ
  obtain ⟨n, hn⟩ := Gammaℝ_eq_zero_iff.mp hΓ
  cases n with
  | zero => exact hs0 (by simpa using hn)
  | succ n => exact htriv ⟨n, by rw [hn]; push_cast; ring⟩
