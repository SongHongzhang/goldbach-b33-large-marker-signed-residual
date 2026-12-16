import Mathlib

namespace B33

open Finset

theorem paired_measure {ι : Type*} (S : Finset ι) (w : ι → ℝ)
    (x : ℝ) (h : ∀ i ∈ S, w i ≤ x) :
    ∑ i ∈ S, w i ≤ S.card * x := by
  simpa using (sum_le_sum h)

theorem layer_growth {t u r y : ℝ} (ht : 2*t ≤ 1) (hu : u ≤ r) :
    u + 2*t*(y-u) ≤ r + 2*t*(y-r) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hu)]

theorem split_shift {U e a v : ℝ} (he : 0 < e)
    (ha : 0 < a) (hv : 0 < v) :
    (U/a < e*v ∧ e*v ≤ U) ↔ (1 ≤ U/(e*v) ∧ U/(e*v) < a) := by
  rw [div_lt_iff₀ ha, le_div_iff₀ (by positivity : 0 < e*v),
    div_lt_iff₀ (by positivity : 0 < e*v), one_mul, mul_comm a]
  exact and_comm

theorem integral_cost :
    0.015+0.0035*Real.log 2+2*(1-0.015)*0.0017+
    0.0034*Real.log (1/0.0017) < 0.043 := by
  have he : (2.718:ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  have h : Real.log 2 < 0.7 := by
    have k : (2:ℝ)^10 < Real.exp 7 := by
      calc
        _ < (2.718:ℝ)^7 := by norm_num
        _ ≤ (Real.exp 1)^7 := by gcongr
        _ = Real.exp 7 := by rw [← Real.exp_nat_mul]; norm_num
    have l := (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 2^10)).mpr k
    rw [Real.log_pow] at l
    norm_num at l
    linarith
  have k : Real.log (1/0.0017) < 6.4 := by
    apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 1/0.0017)).mpr
    calc
      _ < (2.718:ℝ)^6 * 1.1^4 := by norm_num
      _ ≤ (Real.exp 1)^6 * (Real.exp 0.1)^4 := by
        gcongr
        linarith [Real.add_one_le_exp (0.1:ℝ)]
      _ = Real.exp 6.4 := by rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add]; norm_num
  linarith

#print axioms paired_measure
#print axioms layer_growth
#print axioms split_shift
#print axioms integral_cost
end B33
