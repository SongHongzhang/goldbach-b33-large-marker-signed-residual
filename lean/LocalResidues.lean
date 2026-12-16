import Mathlib

namespace B33
open Finset

theorem lr_support {x u : ℝ} (hx : 0.35 ≤ x) (hx' : x ≤ 0.38)
    (hu : 0.03551 ≤ u) (hu' : u ≤ 0.03554) :
    0.31 < x-u ∧ x-u < 0.35 ∧ u < 0.03555 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem lr_tails {a d : ℝ} (ha : 0.56955 < a) (ha' : a ≤ 0.5785)
    (hd : 0.0582357 < d) (hd' : d ≤ 0.0625) :
    a+d+0.35 ≤ 0.991 ∧ 1-a-d < 0.373 := by constructor <;> linarith

theorem lr_cross {m v r n : ℝ} (hr : 0 ≤ r) (h : n ≤ m*(1+r)) (he : m+v=n)
    (hv : 0 ≤ v) : v ≤ n*r := by nlinarith [mul_nonneg hv hr]

theorem lr_match {ι : Type*} (I : Finset ι) (f g : ι → ℝ)
    (h : 0 < ∑ i ∈ I, g i) :
    let r := (∑ i ∈ I, f i)/(∑ i ∈ I, g i)
    ∑ i ∈ I, (f i-r*g i) = 0 := by
  dsimp
  rw [sum_sub_distrib, ← mul_sum, div_mul_cancel₀ _ h.ne', sub_self]

theorem lr_cost {x y c : ℝ} (h' : |y| ≤ 1/2 * |x|)
    (b : |x| ≤ |y| + c/2) : |x| ≤ c := by linarith only [h',b]

theorem lr_positive {a b : ℝ} (ha : 0 < a) (hb : |b| ≤ a/2) : 0 < a+b := by
  linarith [(abs_le.mp hb).1]

theorem lr_gram {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (χ : ι → κ → ℂ) (c : ι → ℂ) (w : κ → ℂ) (j : ι) :
    ∑ t ∈ J, χ j t * (w t * ∑ i ∈ I, c i * star (χ i t)) =
    ∑ i ∈ I, c i * ∑ t ∈ J, w t * (χ j t * star (χ i t)) := by
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun t _ => ?_
  ring

theorem lr_test {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (χ : ι → κ → ℂ) (c : ι → ℂ) (w : κ → ℂ)
    (h : ∀ i ∈ I, ∑ t ∈ J, w t * χ i t = 0) :
    ∑ t ∈ J, w t * (∑ i ∈ I, c i * χ i t) = 0 := by
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_eq_zero fun i hi => ?_
  simp_rw [← mul_assoc, mul_comm (w _) (c i), mul_assoc, ← mul_sum, h i hi, mul_zero]

theorem lr_error {a b c d : ℝ} (h : |a-b| ≤ d) (h' : |b-c| ≤ d) :
    |a-c| ≤ 2*d := by linarith [abs_sub_le a b c]

end B33
#print axioms B33.lr_support
#print axioms B33.lr_tails
#print axioms B33.lr_cross
#print axioms B33.lr_match
#print axioms B33.lr_cost
#print axioms B33.lr_positive
#print axioms B33.lr_gram
#print axioms B33.lr_test
#print axioms B33.lr_error
