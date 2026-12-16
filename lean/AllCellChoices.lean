import Mathlib

namespace B33
open Finset

theorem ac_large {b x : ℝ} (hb : 1/4 ≤ b) (hx : 0 ≤ x) :
    x/4 ≤ b*x := by nlinarith

theorem ac_right {ρ s : ℝ} (hr : 0.507 < ρ) (hr' : ρ ≤ 0.50713)
    (hs : 0.1421 < s) (hs' : s < 0.14405) :
    0.35 < ρ-s ∧ ρ-s < 0.36705 := by constructor <;> linarith

theorem ac_signed {b z x y o : ℝ} (hb : b < 1/4) (hz : 0 ≤ z)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ho : 0 ≤ o) :
    3*x/4-y ≤ max ((1-b)*x-(1-z)*y+o) 0 := by
  apply le_trans _ (le_max_left _ _)
  nlinarith [mul_nonneg hz hy]

theorem ac_total {x y d c t e : ℝ} (h : c*t-e ≤ x)
    (hy : y ≤ 0.63*x+e) (hd : 0 ≤ d) (he : 0 ≤ e) :
    0.12*c*t-d-2*e ≤ 3*(x-d)/4-y := by linarith

theorem ac_absorb {c t d : ℝ} (h : d ≤ 0.06*c*t) :
    0.06*c*t ≤ 0.12*c*t-d := by linarith

theorem ac_min (b p q : ℝ) :
    min p q ≤ (if 1/4 ≤ b then p else 0) + (if b < 1/4 then q else 0) := by
  by_cases h : 1/4 ≤ b
  · rw [ite_eq_left h, ite_eq_right (not_lt.mpr h), add_zero]
    exact min_le_left p q
  · rw [ite_eq_right h, ite_eq_left (lt_of_not_ge h), zero_add]
    exact min_le_right p q

theorem ac_partition {ι : Type*} (I : Finset ι) (b p q w : ι → ℝ)
    (hw : ∀ i ∈ I, 0 ≤ w i) :
    ∑ i ∈ I, w i * min (p i) (q i) ≤
    (∑ i ∈ I, w i * (if 1/4 ≤ b i then p i else 0)) +
    (∑ i ∈ I, w i * (if b i < 1/4 then q i else 0)) := by
  rw [← sum_add_distrib]
  refine sum_le_sum fun i hi => ?_
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left (ac_min _ _ _) (hw i hi)

theorem ac_combine {x p q c d e : ℝ} (hp : c*p-e ≤ x) (hq : d*q-e ≤ x)
    (hp' : 0 ≤ p) (hq' : 0 ≤ q) :
    min c d * (p+q)/2-e ≤ x := by
  rw [mul_add]
  linarith [mul_le_mul_of_nonneg_right (min_le_left c d) hp',
    mul_le_mul_of_nonneg_right (min_le_right c d) hq']

end B33
#print axioms B33.ac_large
#print axioms B33.ac_right
#print axioms B33.ac_signed
#print axioms B33.ac_total
#print axioms B33.ac_absorb
#print axioms B33.ac_min
#print axioms B33.ac_partition
#print axioms B33.ac_combine
