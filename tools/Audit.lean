import Main
import Lean

-- Save the modules Lean actually loaded when comparing a Trailmark census.
run_cmd do
  if let some path ← IO.getEnv "RH_AUDIT_MODULES" then
    let names := (← Lean.getEnv).allImportedModuleNames.map (·.toString)
    IO.FS.writeFile path (String.intercalate "\n" names.toList ++ "\n")

-- Check the endpoints against Mathlib's functions without using the project's proposition aliases.
#check (riemannHypothesis : RiemannHypothesis)
#check (riemannZeta_eq_zero_re : ∀ s : ℂ, riemannZeta s = 0 →
  (¬ ∃ n : ℕ, s = -2 * ((n : ℂ) + 1)) → s ≠ 1 → s.re = 1 / 2)
#check (LFunction_ne_zero_of_half_lt_re : ∀ (N : ℕ) [NeZero N]
  (χ : DirichletCharacter ℂ N) (s : ℂ), 1 / 2 < s.re → (χ ≠ 1 ∨ s ≠ 1) →
  DirichletCharacter.LFunction χ s ≠ 0)
#check (LFunction_eq_zero_re : ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N)
  (s : ℂ), 0 < s.re → s.re < 1 → DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2)
#check (LFunction_eq_zero_re_of_isPrimitive : ∀ (N : ℕ) [NeZero N]
  (χ : DirichletCharacter ℂ N), χ.IsPrimitive → ∀ s : ℂ, 0 < s.re → s.re < 1 →
  DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2)

#print axioms riemannHypothesis
#print axioms riemannZeta_eq_zero_re
#print axioms LFunction_ne_zero_of_half_lt_re
#print axioms LFunction_eq_zero_re
#print axioms LFunction_eq_zero_re_of_isPrimitive
