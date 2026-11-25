import Mathlib.NumberTheory.DirichletCharacter.Bounds
import Mathlib.NumberTheory.LSeries.DirichletContinuation

theorem Claim.factor_ne_zero {M : ℕ} (ψ : DirichletCharacter ℂ M) {s : ℂ} (hs : 0 < s.re) (p : ℕ)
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

/-- In the positive half-plane, passing to the conductor preserves the zeros of the L-function
at every point where the change-of-level formula applies. -/
theorem DirichletCharacter.LFunction_eq_zero_iff_primitiveCharacter {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) [NeZero χ.conductor] {s : ℂ} (hs : 0 < s.re)
    (hχs : χ ≠ 1 ∨ s ≠ 1) : LFunction χ s = 0 ↔ LFunction χ.primitiveCharacter s = 0 := by
  have hprim : χ.primitiveCharacter ≠ 1 ∨ s ≠ 1 := hχs.imp_left fun hχ h =>
    hχ (by rw [← χ.changeLevel_primitiveCharacter, h, changeLevel_one])
  have hlevel := LFunction_changeLevel χ.conductor_dvd_level χ.primitiveCharacter hprim
  rw [χ.changeLevel_primitiveCharacter] at hlevel
  rw [hlevel, mul_eq_zero]
  exact or_iff_left (Finset.prod_ne_zero_iff.mpr fun p hp =>
    Claim.factor_ne_zero _ hs p (Nat.prime_of_mem_primeFactors hp))
