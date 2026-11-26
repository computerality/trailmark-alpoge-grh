import Development.AutomorphicArithmetic.AutomorphicVarieties.PatchingModules.NilpotentLevelLowering.LevelModule

open IsDedekindDomain ValuativeRel IsLocalRing
open UpperTheory.V.W UpperTheory.V.Hi UpperTheory.V.AlgebraTools UpperTheory.V.Pa UpperTheory.V.Pa.Lev

attribute [local instance] GlobalTheory.LocalData.complRel GlobalTheory.LocalData.isLocalField

/-- The product subgroup fixes a vector exactly when each coordinate subgroup fixes it. -/
theorem UpperTheory.Reformulated.B.Gr34.mem_UC
    {L : Type} [Field L] [NumberField L] {n q : ℕ} {w : Fin q → Plc L}
    {A M : Type} [CommRing A] [AddCommGroup M] [Module A M]
    (ρ : Representation A (GV n w) M) (C : ∀ j, Subgroup 𝓀[(w j).adicCompletion L]ˣ) (m : M) :
    m ∈ fixd ρ (UC n w C) ↔ ∀ j, m ∈ fixd (ρ.comp (atJ n w j)) (iwC _ n (C j)) := by
  letI : MulAction (GV n w) M := MulAction.compHom M ρ
  change (Subgroup.pi Set.univ _ ≤ MulAction.stabilizer (GV n w) m) ↔ _
  rw [Subgroup.pi_le_iff]
  simp only [Subgroup.map_le_iff_le_comap]
  rfl
