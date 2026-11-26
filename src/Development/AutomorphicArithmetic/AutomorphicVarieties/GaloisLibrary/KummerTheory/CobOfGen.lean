import ReciprocityTheory.Hypotheses.GalCohDefs

open ReciprocityTheory.Gal

/-- A continuous cocycle trivial on the kernel of a procyclic character is a coboundary
when the generator minus the identity acts surjectively. -/
theorem UpperTheory.V.Kum.cobOfGen (l : ℕ) [Fact l.Prime] (Γ : Type) [Group Γ]
    [TopologicalSpace Γ] [IsTopologicalGroup Γ] [CompactSpace Γ] (χ : Γ →* ℤ_[l]ˣ)
    (R M : Type) [CommRing R] [AddCommGroup M] [Module R M] [TopologicalSpace M]
    [DiscreteTopology M] (ρ : Representation R Γ M) (γ : Γ) (hχ : Continuous χ)
    (hρ : ContAction ρ) (hker : ∀ g, χ g = 1 → ∀ m, ρ g m = m)
    (hgen : ∀ g, χ g ∈ (Subgroup.zpowers (χ γ)).topologicalClosure)
    (hsurj : Function.Surjective fun m => ρ γ m - m) (z : Γ → M) (hz : z ∈ Z1 ρ)
    (hzker : ∀ g, χ g = 1 → z g = 0) : z ∈ B1 ρ := by
  obtain ⟨m, hm⟩ := hsurj (z γ)
  let w := z - d0 ρ m
  have hw : w ∈ Z1 ρ :=
    (Z1 ρ).sub_mem hz (coboundaries_le_cocycles ρ hρ ⟨m, rfl⟩)
  have h1 : w 1 = 0 := by simpa using (hw.2 1 1)
  -- The cocycle law makes the zero set a closed subgroup.
  let S : Subgroup Γ :=
    { carrier := {g | w g = 0}
      one_mem' := h1
      mul_mem' := fun {a b} ha hb => by
        change w a = 0 at ha
        change w b = 0 at hb
        change w (a * b) = 0
        simp [hw.2 a b, ha, hb]
      inv_mem' := fun {a} ha => by
        change w a = 0 at ha
        simpa [ha, h1] using (hw.2 a⁻¹ a).symm }
  have hS : IsClosed (S : Set Γ) := isClosed_eq hw.1 continuous_const
  have hkerS : χ.ker ≤ S := by
    intro g hg
    change z g - (ρ g m - m) = 0
    rw [hzker g hg, hker g hg m, sub_self, sub_self]
  have hγ : γ ∈ S := sub_eq_zero.mpr hm.symm
  -- Its image is closed by compactness and contains the generating powers.
  have hclosure := (Subgroup.zpowers (χ γ)).topologicalClosure_minimal
    (Subgroup.zpowers_le.mpr (show χ γ ∈ S.map χ from ⟨γ, hγ, rfl⟩))
    (hχ.isClosedMap _ hS)
  refine (mem_coboundaries1 ρ z).2 ⟨m, fun g => ?_⟩
  have hg : g ∈ (S.map χ).comap χ := hclosure (hgen g)
  rw [Subgroup.comap_map_eq_self hkerS] at hg
  exact sub_eq_zero.mp (show w g = 0 from hg)
