import Mathlib

namespace B33

theorem union_cover {u v a b d x : ℝ} (ha : 0 ≤ d) (hd : d ≤ a)
    (h : u ≤ d + b + x ∧ d + b + x ≤ v) :
    u - b - a ≤ x ∧ x ≤ v - b ∧ v - b - (u - b - a) = v - u + a := by
  obtain ⟨h₁,h₂⟩ := h
  exact ⟨by linarith, by linarith, by ring⟩

theorem dyadic_piece {s t Z : ℝ} (hz : 0 < Z) (hs : Z ≤ s)
    (ht : s ≤ t) (hu : t ≤ 2*Z) :
    (t-s)/Z ≤ 2*(Real.log t - Real.log s) := by
  have h : 0 < s := hz.trans_le hs
  have k : 0 < t := h.trans_le ht
  have he := Real.log_le_sub_one_of_pos (div_pos h k)
  rw [Real.log_div h.ne' k.ne'] at he
  have aux : (t-s)/t ≤ Real.log t - Real.log s := by
    rw [sub_div, div_self k.ne']
    linarith
  apply le_trans _ (mul_le_mul_of_nonneg_left aux (by norm_num : (0:ℝ) ≤ 2))
  rw [← mul_div_assoc, div_le_div_iff₀ hz k]
  nlinarith [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hu)]

theorem moving_log : Real.log (1/0.035) < 3.5 ∧ Real.log (1/0.001) < 7 ∧
    Real.log 20 < 4 := by
  have h : (2.7:ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  refine ⟨?_,?_,?_⟩
  · apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 1/0.035)).mpr
    calc
      _ < (2.7:ℝ)^3 * 1.5 := by norm_num
      _ ≤ (Real.exp 1)^3 * Real.exp 0.5 := by
        gcongr
        linarith [Real.add_one_le_exp (0.5:ℝ)]
      _ = Real.exp 3.5 := by rw [← Real.exp_nat_mul, ← Real.exp_add]; norm_num
  · apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 1/0.001)).mpr
    calc
      _ < (2.7:ℝ)^7 := by norm_num
      _ ≤ (Real.exp 1)^7 := by gcongr
      _ = Real.exp 7 := by rw [← Real.exp_nat_mul]; norm_num
  · apply (Real.log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 20)).mpr
    calc
      _ < (2.7:ℝ)^4 := by norm_num
      _ ≤ (Real.exp 1)^4 := by gcongr
      _ = Real.exp 4 := by rw [← Real.exp_nat_mul]; norm_num

theorem moving_budget :
    0.0155 + 0.015*0.035 + 2*(1-0.015)*0.001 +
    0.0035*Real.log (1/0.035) + 0.0018*Real.log (1/0.001) < 0.043 ∧
    26 * max (0.035:ℝ) (2*0.001) < 1 ∧
    -1+0.044+0.2+0.18*Real.log 20 < 0 := by
  obtain ⟨a,b,c⟩ := moving_log
  refine ⟨by linarith, by norm_num, by linarith⟩

#print axioms union_cover
#print axioms dyadic_piece
#print axioms moving_log
#print axioms moving_budget
end B33
