import Mathlib

open Complex

/-- Right-half-plane nonvanishing implies RH by reflecting a nontrivial zero of completed zeta. -/
theorem Formalism.VW.rh_of_right
    (hz : ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0) : RiemannHypothesis := by
  intro s hs htriv hs1
  rcases lt_trichotomy s.re (1 / 2) with hleft | hon | hright
  · have hs0 : s ≠ 0 := by rintro rfl; rw [riemannZeta_zero] at hs; norm_num at hs
    -- The gamma factor can vanish only at zero and the excluded negative even integers.
    have hgamma : Gammaℝ s ≠ 0 := by
      intro h
      obtain ⟨n, hn⟩ := Gammaℝ_eq_zero_iff.mp h
      cases n with
      | zero => exact hs0 (by simpa using hn)
      | succ n => exact htriv ⟨n, by rw [hn]; push_cast; ring⟩
    have hcompleted : completedRiemannZeta s = 0 := by
      rw [riemannZeta_def_of_ne_zero hs0, div_eq_zero_iff] at hs
      exact hs.resolve_right hgamma
    have hreflected : riemannZeta (1 - s) = 0 := by
      rw [riemannZeta_def_of_ne_zero (sub_ne_zero.mpr hs1.symm),
        completedRiemannZeta_one_sub, hcompleted, zero_div]
    exact absurd hreflected (hz (1 - s) (by rw [sub_re, one_re]; linarith)
      (fun h => hs0 (sub_eq_self.mp h)))
  · exact hon
  · exact absurd hs (hz s hright hs1)
