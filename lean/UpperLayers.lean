import Mathlib

namespace B33
open Finset

theorem ul_local {p : ℝ} (hp : 2 < p) :
    (1 - 1/p) / (1 - 1/(p-1)) = 1+1/(p*(p-2)) := by
  have h : p ≠ 0 := by linarith
  have h' : p - 1 ≠ 0 := by linarith
  have h'' : p - 2 ≠ 0 := by linarith
  rw [show 1 - 1/(p-1) = (p-2)/(p-1) by field_simp; ring]
  field_simp
  ring

theorem ul_mixed {b x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h : x+y < b) :
    0 < b*(b-x-y)/((b-x)*(b-y)) ∧
    b*(b-x-y)/((b-x)*(b-y)) = 1-x*y/((b-x)*(b-y)) ∧
    b*(b-x-y)/((b-x)*(b-y)) < 1 := by
  have h₁ : 0 < b-x := by linarith
  have h₂ : 0 < b-y := by linarith
  have h₃ : 0 < b-x-y := by linarith
  have h₄ : 0 < b := by linarith
  have hd := mul_pos h₁ h₂
  refine ⟨div_pos (mul_pos h₄ h₃) hd, ?_, (div_lt_one hd).mpr ?_⟩
  · field_simp
    ring
  · nlinarith

theorem ul_two_log {b x y : ℝ} (hx : 0 < x) (hy : 0 < y) (h : x+y < b) :
    Real.log b - Real.log (b-x) - Real.log (b-y) + Real.log (b-x-y) < 0 := by
  obtain ⟨hp, _, hl⟩ := ul_mixed hx hy h
  have hb : 0 < b := by linarith
  have ha₁ : 0 < b-x := by linarith
  have ha₂ : 0 < b-y := by linarith
  have ha₃ : 0 < b-x-y := by linarith
  have ha := Real.log_neg hp hl
  rw [Real.log_div (by positivity : b*(b-x-y) ≠ 0) (by positivity),
      Real.log_mul (by linarith) (by linarith), Real.log_mul (by linarith) (by linarith)] at ha
  linarith

theorem ul_distinct {X : Type*} [DecidableEq X] (I : Finset X) (w : X → ℝ)
    (hw : ∀ i ∈ I, 0 ≤ w i) :
    (∑ i ∈ I, ∑ j ∈ I.erase i, w i*w j) ≤ (∑ i ∈ I, w i)^2 := by
  rw [sq, sum_mul_sum]
  exact sum_le_sum fun i hi => sum_le_sum_of_subset_of_nonneg (erase_subset i I)
    fun j hj _ => mul_nonneg (hw _ hi) (hw _ hj)

theorem ul_tail {r : ℝ} (hr : 0 ≤ r) (h : r ≤ 1/2) (m : ℕ) :
    (∑ i ∈ range m, r^(3+i)) ≤ 2*r^3 := by
  have h₁ : (∑ i ∈ range m, r^i) ≤ 2 := by
    have hh := geom_sum_mul r m
    have hn : 0 ≤ r^m := pow_nonneg hr _
    have hp : 0 ≤ ∑ i ∈ range m, r^i := sum_nonneg fun i _ => pow_nonneg hr _
    nlinarith
  simp_rw [pow_add]
  rw [← mul_sum, mul_comm 2]
  exact mul_le_mul_of_nonneg_left h₁ (pow_nonneg hr _)

theorem ul_scale {n L t s : ℝ} (hl : L ≠ 0) (ht : t ≠ 0) :
    n*L*(s*t^3/L)*t^3*(1/t^3)^2 = n*s ∧
    n*L*(s*t^3/L)*t^3*(1/t^3)^3 = n*s/t^3 := by
  constructor <;> field_simp

theorem ul_column {a b c d z : ℝ} (h : a+b=c+d) :
    z*a - (1-z)*b - (z*c - (1-z)*d) = a-c := by
  linear_combination (z-1)*h

end B33

#print axioms B33.ul_local
#print axioms B33.ul_mixed
#print axioms B33.ul_two_log
#print axioms B33.ul_distinct
#print axioms B33.ul_tail
#print axioms B33.ul_scale
#print axioms B33.ul_column
