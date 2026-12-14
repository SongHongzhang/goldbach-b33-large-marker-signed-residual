import Mathlib

namespace B33
open Finset Real

theorem log_balance :
    let z := 1 / log 2
    1 < z ∧ z < 3/2 ∧
    z - z*log z = 2*(z/2) - 1 - z*log (z/2) ∧
    0 < z - z*log z ∧ z - z*log z < 1 := by
  let z := 1 / log 2
  have hp : 0 < log 2 := by linarith [log_two_gt_d9]
  have ha : 1 < z := (lt_div_iff₀ hp).mpr (by linarith [log_two_lt_d9])
  have hb : z < 3/2 := (div_lt_iff₀ hp).mpr (by linarith [log_two_gt_d9])
  have hz : 0 < z := by linarith
  have ht : z * log 2 = 1 := div_mul_cancel₀ _ hp.ne'
  refine ⟨ha,hb,?_,?_,?_⟩
  · change z - z*log z = 2*(z/2) - 1 - z*log (z/2)
    rw [log_div hz.ne' (by norm_num)]
    linarith
  · have h : log z < 1 := by linarith [log_le_sub_one_of_pos hz]
    exact sub_pos.mpr (mul_lt_of_lt_one_right hz h)
  · have h := log_lt_sub_one_of_pos (inv_pos.mpr hz) (inv_ne_one.mpr ha.ne')
    rw [log_inv] at h
    have hi := mul_lt_mul_of_pos_left h hz
    rw [mul_sub, mul_inv_cancel₀ hz.ne'] at hi
    change z - z*log z < 1
    linarith

/-- The two weights cover every possible value of the factor count. -/
theorem split_count {ι : Type*} (S : Finset ι) (w Ω : ι → ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i) {z : ℝ} (hz : 1 < z) (hz' : z < 2)
    (R : ℝ) :
    (∑ i ∈ S, w i) ≤
      (∑ i ∈ S, w i * exp ((Ω i - R) * log z)) +
      ∑ i ∈ S, w i * exp ((Ω i - R) * log (z/2)) := by
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  have h := hw i hi
  rcases le_total R (Ω i) with ho | ho
  · have he := Real.one_le_exp_iff.mpr (mul_nonneg (sub_nonneg.mpr ho)
      (Real.log_pos hz).le)
    exact le_add_of_le_of_nonneg (le_mul_of_one_le_right h he) (by positivity)
  · have he := Real.one_le_exp_iff.mpr (mul_nonneg_of_nonpos_of_nonpos
      (sub_nonpos.mpr ho) (Real.log_neg (by linarith : 0 < z/2) (by linarith)).le)
    exact le_add_of_nonneg_of_le (by positivity) (le_mul_of_one_le_right h he)

/-- Summation with an auxiliary common divisor. -/
theorem factor_majorant {ι : Type*} (S : Finset ι) (D : Finset ℕ)
    (w : ι → ℝ) (hw : ∀ i ∈ S, 0 ≤ w i) (a : ι → ℕ)
    (f : ι → ι → ℝ)
    (h : ∀ i ∈ S, ∀ j ∈ S,
      f i j ≤ ∑ d ∈ D, if d ∣ a i ∧ d ∣ a j then (d:ℝ) else 0) :
    (∑ i ∈ S, ∑ j ∈ S, w i * w j * f i j) ≤
    ∑ d ∈ D, (d:ℝ) * (∑ i ∈ S, if d ∣ a i then w i else 0)^2 := by
  calc
    _ ≤ ∑ i ∈ S, ∑ j ∈ S, w i * w j *
        (∑ d ∈ D, if d ∣ a i ∧ d ∣ a j then (d:ℝ) else 0) :=
      sum_le_sum fun i hi => sum_le_sum fun j hj =>
        mul_le_mul_of_nonneg_left (h i hi j hj) (mul_nonneg (hw _ hi) (hw _ hj))
    _ = _ := by
      simp only [sq, sum_mul_sum]
      simp only [mul_sum]
      conv_rhs => rw [sum_comm]
      refine sum_congr rfl fun i _ => ?_
      conv_rhs => rw [sum_comm]
      refine sum_congr rfl fun j _ => sum_congr rfl fun d _ => ?_
      by_cases hi : d ∣ a i <;> by_cases hj : d ∣ a j <;> simp [hi,hj]
      ring

end B33

#print axioms B33.log_balance
#print axioms B33.split_count
#print axioms B33.factor_majorant
