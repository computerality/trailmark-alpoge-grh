import Formalism.PadicSubsetSums.StableGradedCounts.IRRPrimeRecipSum

open Formalism.IrreducibleCountingLemmas.GaloisIrreducibility.PrimeCountingLemmas

namespace PrimeIntervalWeights

private def countWith (weight : ℕ → ℕ) (F r a b : ℕ) : ℕ :=
  bsum (fun p => bif test F r a b p then weight p else 0) (Nat.log2 a) (b / 2)

/-- The one-bin estimate counts each eligible prime with weight 1/a.
At a = 11153, it would take at least 558 primes to reach 1/20. -/
example : countWith (fun _ => 1) (Nat.factorial 141) 141 11153 12268 = 550 := by decide +kernel

/-- Primes up to 3a/4 can be credited 4/(3a). All other eligible primes receive 1/a. -/
private def weight (a p : ℕ) : ℕ := if 4 * p ≤ 3 * a then 4 else 3

private theorem weight_mul_le {a p : ℕ} (hpa : p ≤ a) : weight a p * p ≤ 3 * a := by
  unfold weight
  split <;> omega

private theorem interval_sound {F r a b : ℕ} (hF : F = r.factorial) (ha : 0 < a)
    (h : 3 * a ≤ 20 * countWith (weight a) F r a b) (N : ℕ) (lo : a ≤ N) (hi : N ≤ b) :
    (1 : ℝ) / 20 ≤ S N := by
  apply chk_sound (M := 3 * a) (by omega) hF _ N lo hi
  rw [chk, Nat.ble_eq]
  apply h.trans (Nat.mul_le_mul_left 20 ?_)
  simp only [countWith, bsum_eq]
  refine Finset.sum_le_sum fun p _ => ?_
  cases ok : test F r a b p with
  | false => simp [term, ok]
  | true =>
    simp only [term, ok, Bool.cond_true]
    obtain ⟨hp, _, hpa⟩ := test_spec hF ok
    exact (Nat.le_div_iff_mul_le hp.pos).2 (weight_mul_le (by omega))

private def checkIntervals (F r target : ℕ) : ℕ → ℕ → Bool
  | 0, a => target ≤ a
  | fuel + 1, a =>
    let b := a + a / 10
    decide (target ≤ a) ||
      (decide (3 * a ≤ 20 * countWith (weight a) F r a b) && checkIntervals F r target fuel (b + 1))

private theorem checkIntervals_sound {F r target : ℕ} (hF : F = r.factorial) :
    ∀ fuel a, 0 < a → checkIntervals F r target fuel a = true →
      ∀ N, a ≤ N → N < target → (1 : ℝ) / 20 ≤ S N := by
  intro fuel
  induction fuel with
  | zero =>
    intro a _ ok N lo hi
    simp [checkIntervals] at ok
    omega
  | succ fuel ih =>
    intro a ha ok N lo hi
    simp only [checkIntervals, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at ok
    rcases ok with done | ⟨step, rest⟩
    · omega
    · by_cases hN : N ≤ a + a / 10
      · exact interval_sound hF ha step N lo hN
      · exact ih _ (by omega) rest N (by omega) hi

-- Use the same starts, endpoints and primality tests as the production certificates.
private theorem first : checkIntervals (Nat.factorial 13) 13 196 60 100 = true := by decide +kernel
private theorem second : checkIntervals (Nat.factorial 31) 31 1024 60 196 = true := by decide +kernel
private theorem third : checkIntervals (Nat.factorial 141) 141 20000 60 1024 = true := by decide +kernel

/-- An alternative proof of the production prime-reciprocal bound on 100 ≤ N < 20000. -/
theorem lower_bound (N : ℕ) (lo : 100 ≤ N) (hi : N < 20000) : (1 : ℝ) / 20 ≤ S N := by
  by_cases h : N < 196
  · exact checkIntervals_sound rfl _ _ (by decide) first N lo h
  by_cases h' : N < 1024
  · exact checkIntervals_sound rfl _ _ (by decide) second N (by omega) h'
  · exact checkIntervals_sound rfl _ _ (by decide) third N (by omega) hi

end PrimeIntervalWeights
