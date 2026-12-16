import DivisorPair
namespace B33
open ArithmeticFunction

theorem add_inner_window (v U B : ℕ) (f : ℕ → ℝ) (hB : 1 ≤ B) :
    (∑ b ∈ v.divisors, if B < b then f b *
      ((∑ d ∈ b.divisors, if d ≤ U then moebius d else 0 : ℤ) : ℝ) else 0) =
    ∑ b ∈ v.divisors, if B < b then f b *
      ((∑ d ∈ b.divisors, if ¬ b.minFac ∣ d ∧ d ≤ U ∧ U < b.minFac*d
        then moebius d else 0 : ℤ) : ℝ) else 0 := by
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases h : B < b
  · have hb : b ≠ 1 := by omega
    rw [dp_pair (Nat.minFac_prime hb) (Nat.minFac_dvd b)]
  · simp [h]

theorem inner_window_primes {b d q : ℕ} (hd : d ∣ b) (h : ¬ b.minFac ∣ d)
    (hq : q.Prime) :
    (q ∣ d → b.minFac < q) ∧ (q ∣ b/d → b.minFac ≤ q) := by
  constructor
  · intro hqd
    have hl := Nat.minFac_le_of_dvd hq.two_le (hqd.trans hd)
    exact lt_of_le_of_ne hl (fun he => h (he.symm ▸ hqd))
  · intro hqd
    exact Nat.minFac_le_of_dvd hq.two_le (hqd.trans (Nat.div_dvd_of_dvd hd))

theorem inner_choice {b v d : ℕ} (hd : d ∣ b) (hb : b ∣ v) (hp : 0 < d) :
    b/d ∣ v/d ∧ d*(b/d)=b := by
  refine ⟨?_,Nat.mul_div_cancel' hd⟩
  apply Nat.dvd_of_mul_dvd_mul_left hp
  rw [Nat.mul_div_cancel' hd,Nat.mul_div_cancel' (hd.trans hb)]
  exact hb

theorem inner_lengths :
    (1/16:ℝ)+1.5*0.5382 < 1 ∧ (1/16:ℝ)+0.5+0.01 < 1 ∧
    (1/16:ℝ) - 0.02 > 0.04 := by norm_num

theorem inner_sieve_logs :
    Real.log (2 / 0.0036) < 6.4 ∧ Real.log (2 / 0.003) < 6.6 := by
  constructor
  · apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 2 / 0.0036)).mpr
    calc
      _ < (2.7:ℝ)^6 * (1+0.2)^2 := by norm_num
      _ ≤ (Real.exp 1)^6 * (Real.exp 0.2)^2 := by
        gcongr
        · linarith [Real.exp_one_gt_d9]
        · linarith [Real.add_one_le_exp 0.2]
      _ = Real.exp 6.4 := by rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add]; norm_num
  · apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 2 / 0.003)).mpr
    calc
      _ < (2.7:ℝ)^6 * (1+0.2)^3 := by norm_num
      _ ≤ (Real.exp 1)^6 * (Real.exp 0.2)^3 := by
        gcongr
        · linarith [Real.exp_one_gt_d9]
        · linarith [Real.add_one_le_exp 0.2]
      _ = Real.exp 6.6 := by rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add]; norm_num

theorem inner_sieve_cost :
    (0.016:ℝ) + 0.0036*(1+6.4) < 0.043 ∧
    (0.020:ℝ) + 0.003*(1+6.6) < 0.043 ∧
    (0.044:ℝ)+0.03+2*0.007*7 < 1 := by norm_num

#print axioms add_inner_window
#print axioms inner_window_primes
#print axioms inner_choice
#print axioms inner_lengths
#print axioms inner_sieve_logs
#print axioms inner_sieve_cost
end B33
