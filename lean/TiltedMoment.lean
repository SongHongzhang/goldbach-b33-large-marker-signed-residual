import Mathlib

namespace B33

open Finset

theorem tm_local {z p : ℝ} (hz : 0 < z ∧ z < 1) (hp : 2 ≤ p) :
    let d := 1-(1-z)/p
    0 < d ∧ z ≤ z/d ∧ z/d ≤ 1 ∧ d*((z/d)/p)=z/p := by
  dsimp
  have h : 0 < p := by linarith
  have h1 : 0 ≤ (1-z)/p := div_nonneg (by linarith) h.le
  have h2 : (1-z)/p ≤ 1-z := (div_le_iff₀ h).mpr (by nlinarith)
  have hd : 0 < 1-(1-z)/p := by linarith
  refine ⟨hd, (le_div_iff₀ hd).mpr ?_, (div_le_iff₀ hd).mpr ?_, ?_⟩
  · nlinarith [mul_nonneg hz.1.le h1]
  · linarith
  · rw [← mul_div_assoc, mul_div_cancel₀ _ hd.ne']

theorem tm_selberg {x : ℝ} (hx : x ≠ 0) :
    x*x*(1+(1-x)/x)=x := by
  field_simp
  ring

theorem tm_convolution (r : ℝ) :
    (1-r)-1 = -r ∧ (1-r)-(1-r)=0 := by
  constructor <;> ring

theorem tm_budget {b : ℝ} (hb : 0 < b) (he : b*Real.log 2 = 1) :
    let z := b/2
    let δ := 1-b+b*Real.log b
    (b-1-b*Real.log (b*z) = 2*z-2-2*b*Real.log z) ∧
    ((2*z-2)+(2*z-2-2*b*Real.log z))/2 = -δ := by
  dsimp
  rw [Real.log_mul hb.ne' (by positivity), Real.log_div hb.ne' (by norm_num)]
  constructor <;> linarith

theorem tm_exponent {z : ℝ} (hz : 1/2 < z ∧ z < 1) :
    1-2*z < 0 ∧ 2*z > 1 ∧ (1+(1-z))/2 < 1 ∧ 0 < (1+(1-z))/2 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem tm_support {z b : ℝ} (hz : 1/2 < z ∧ z < 1) (hb : 0 < b) :
    -1-b*Real.log z ≤ 2*z-2-2*b*Real.log z := by
  have h := Real.log_neg (by linarith : 0 < z) hz.2
  nlinarith [mul_neg_of_pos_of_neg hb h]

theorem tm_cs {ι : Type} (s : Finset ι) (c u : ι → ℝ)
    (hu : ∀ i ∈ s, u i ≠ 0) :
    (∑ i ∈ s, |c i|)^2 ≤
    (∑ i ∈ s, (u i * |c i|)^2) * (∑ i ∈ s, (u i)⁻¹ ^ 2) := by
  have ht : (∑ i ∈ s, |c i|) = ∑ i ∈ s, (u i * |c i|) * (u i)⁻¹ := by
    refine sum_congr rfl fun i hi => ?_
    rw [mul_comm (u i), mul_assoc, mul_inv_cancel₀ (hu i hi), mul_one]
  rw [ht]
  exact Finset.sum_mul_sq_le_sq_mul_sq s (fun i => u i * |c i|) (fun i => (u i)⁻¹)


set_option maxRecDepth 4096 in
theorem tm_constants {b : ℝ} (he : b * Real.log 2 = 1) :
    1.44269 < b ∧ b < 1.4427 ∧ 1 < b*(b/2) ∧
    0.084 < 1-b+b*Real.log b := by
  have hp : 0 < Real.log 2 := by linarith [Real.log_two_gt_d9]
  have hb : 1.44269 < b := by
    apply lt_of_mul_lt_mul_right _ hp.le
    linarith [Real.log_two_lt_d9]
  have hu : b < 1.4427 := by
    apply lt_of_mul_lt_mul_right _ hp.le
    linarith [Real.log_two_gt_d9]
  have hr : (1.00574 : ℝ)^64 < b := by
    apply lt_trans _ hb
    norm_num
  have hlog := Real.log_lt_log (by positivity) hr
  rw [Real.log_pow] at hlog
  have hi := Real.log_le_sub_one_of_pos (by norm_num : 0 < (1.00574 : ℝ)⁻¹)
  rw [Real.log_inv] at hi
  norm_num at hi hlog
  have hmin : 0.3652 < Real.log b := by linarith
  refine ⟨hb, hu, by nlinarith, ?_⟩
  nlinarith [mul_lt_mul_of_pos_left hmin (by linarith : 0 < b)]

end B33

#print axioms B33.tm_local
#print axioms B33.tm_selberg
#print axioms B33.tm_convolution
#print axioms B33.tm_budget
#print axioms B33.tm_exponent
#print axioms B33.tm_support
#print axioms B33.tm_cs
#print axioms B33.tm_constants
