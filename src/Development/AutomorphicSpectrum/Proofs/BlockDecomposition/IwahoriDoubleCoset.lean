import Development.AbelianVarietyTheory.Definitions.Divisors.IsUnifAt

open NumberField IsDedekindDomain GlobalTheory.CuspRep GlobalTheory.UnitaryBC Formalism.UG Formalism.BasicNotions
open scoped Classical

namespace GlobalTheory.BCT

/-- The indicator of a double coset depends only on its class in the double quotient.
The homomorphism lets the same argument apply inside a subgroup of the ambient group. -/
private theorem indicator_translate {A G : Type*} [Group A] [Group G] (f : A →* G)
    (K : Subgroup A) (t g : G) {l r : A} (hl : l ∈ K) (hr : r ∈ K) :
    (if ∃ x ∈ K, ∃ z ∈ K, f l * g * f r = f x * t * f z then (1 : ℂ) else 0) =
    (if ∃ x ∈ K, ∃ z ∈ K, g = f x * t * f z then 1 else 0) := by
  let D := K.map f
  have mem_iff (y : G) : (∃ x ∈ K, ∃ z ∈ K, y = f x * t * f z) ↔
      DoubleCoset.mk D D t = DoubleCoset.mk D D y := by
    rw [DoubleCoset.eq]
    constructor
    · rintro ⟨x, hx, z, hz, h⟩
      exact ⟨f x, ⟨x, hx, rfl⟩, f z, ⟨z, hz, rfl⟩, h⟩
    · rintro ⟨_, ⟨x, hx, rfl⟩, _, ⟨z, hz, rfl⟩, h⟩
      exact ⟨x, hx, z, hz, h⟩
  have same := (DoubleCoset.eq D D g (f l * g * f r)).2
    ⟨f l, ⟨l, hl, rfl⟩, f r, ⟨r, hr, rfl⟩, rfl⟩
  simp only [mem_iff, ← same]

variable {E : Type} [Field E] [NumberField E] [IsCMField E] {n : ℕ} {w : Pl E}

theorem dcos_translate (t g : GLw n w) {l r : GLw n w} (hl : l ∈ iwGL n w) (hr : r ∈ iwGL n w) :
    dcos n w t (l * g * r) = dcos n w t g :=
  indicator_translate (MonoidHom.id _) (iwGL n w) t g hl hr

theorem fU_translate (b : GLw n w) (ϖ : (w.adicCompletion E)ˣ) (ν : Fin (n / 2) → ℤ)
    (g : UL n w) {l r : UL n w} (hl : l ∈ iwU n w b) (hr : r ∈ iwU n w b) :
    fU n w b ϖ ν (l * g * r) = fU n w b ϖ ν g :=
  indicator_translate (UL n w).subtype (iwU n w b) _ (g : GLw n w) hl hr

end GlobalTheory.BCT
