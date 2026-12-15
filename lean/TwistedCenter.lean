import Mathlib

namespace B33

open Finset

def tcMean (s : Finset ℕ) (a : ℕ → ℝ) (f : ℕ → ℂ) (d : ℕ) : ℂ :=
  ∑ r ∈ s, (a r : ℂ) * f (d*r)

def tcDiff (s : Finset ℕ) (a : ℕ → ℝ) (f : ℕ → ℂ) (d : ℕ) : ℂ :=
  f d - tcMean s a f d

theorem tc_mean_bound {s : Finset ℕ} {a : ℕ → ℝ} (ha : ∀ r ∈ s, 0 ≤ a r)
    (hn : ∑ r ∈ s, a r = 1) {f : ℕ → ℂ} {d : ℕ} {B : ℝ}
    (hf : ∀ r ∈ s, ‖f (d*r)‖ ≤ B) :
    ‖tcMean s a f d‖ ≤ B := by
  unfold tcMean
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ r ∈ s, a r * B := by
      refine sum_le_sum fun r hr => ?_
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (ha r hr)]
      exact mul_le_mul_of_nonneg_left (hf r hr) (ha r hr)
    _ = B := by rw [← sum_mul, hn, one_mul]

theorem tc_induct {s : Finset ℕ} {a : ℕ → ℝ} (ha : ∀ r ∈ s, 0 ≤ a r)
    (hn : ∑ r ∈ s, a r = 1) {f : ℕ → ℂ} {B : ℝ} {R : ℕ} (k : ℕ)
    (d : ℕ) (hs : ∀ r ∈ s, r ≤ R)
    (hf : ∀ b ≤ d*R^k, ‖f b‖ ≤ B) (hr : 1 ≤ R) :
    ‖(tcDiff s a)^[k] f d‖ ≤ 2^k * B := by
  induction k generalizing d with
  | zero => simpa using hf d (by simp)
  | succ k ih =>
    have h : ∀ r ≤ R, ‖(tcDiff s a)^[k] f (d*r)‖ ≤ 2^k*B := by
      intro r hle
      apply ih
      intro b hb
      apply hf
      rw [pow_succ', ← mul_assoc]
      exact hb.trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hle))
    rw [Function.iterate_succ_apply']
    rw [tcDiff]
    refine (norm_sub_le _ _).trans ?_
    have hd := h 1 hr
    rw [mul_one] at hd
    have hm := tc_mean_bound ha hn (f := (tcDiff s a)^[k] f) (d := d)
      (fun r he => h r (hs r he))
    rw [pow_succ]
    linarith

theorem tc_zero {s : Finset ℕ} {a : ℕ → ℝ}
    (hn : ∑ r ∈ s, a r = 1) (c : ℂ) (d : ℕ) :
    tcDiff s a (fun _ => c) d = 0 := by
  have h : ∑ r ∈ s, (a r : ℂ) = 1 := by exact_mod_cast hn
  simp [tcDiff, tcMean, ← Finset.sum_mul, h]

theorem tc_lengths :
    (0.05255:ℝ)-2*0.023 ≥ 0.0065 ∧
    (0.1381:ℝ)-5*0.023 ≥ 0.0065 ∧
    (0.2006:ℝ)-8*0.023 ≥ 0.0065 ∧
    (0.2631:ℝ)-11*0.023 ≥ 0.0065 := by norm_num

theorem tc_filter (m : ℕ) (w : ℂ) :
    ‖(1-w)^m‖ = ‖1-w‖^m := by rw [norm_pow]

end B33

#print axioms B33.tc_mean_bound
#print axioms B33.tc_induct
#print axioms B33.tc_zero
#print axioms B33.tc_lengths
#print axioms B33.tc_filter
