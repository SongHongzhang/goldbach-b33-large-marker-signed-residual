import Mathlib

namespace B33

open Finset

theorem ratio_slice {r s n g : ℝ} (hr : 0 < r) (hs : 0 < s)
    (hn : 0 ≤ n) (hg : 0 ≤ g) :
    Real.sqrt (g*n/r) * Real.sqrt (g*n/s) =
    g*n / Real.sqrt (r*s) := by
  rw [← Real.sqrt_mul (by positivity)]
  have h : g*n/r*(g*n/s) = (g*n)^2/(r*s) := by field_simp
  rw [h, Real.sqrt_div (by positivity), Real.sqrt_sq (by positivity)]

theorem ratio_tail {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    (r : ℕ) (t : ℝ) (ht : 0 < t) (h : ∀ i ∈ s, t ≤ w i) :
    (∑ i ∈ s, w i) * t^r ≤ ∑ i ∈ s, w i^(r+1) := by
  rw [sum_mul]
  refine sum_le_sum fun i hi => ?_
  rw [pow_succ', mul_comm (w i) (t^r), mul_comm (t^r)]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le (h i hi) r)
    (ht.le.trans (h i hi))

theorem ratio_ramanujan {h d : ℝ} :
    d/h = 1/(h/d) := by simp

theorem ratio_moment {m q j n t : ℝ}
    (hm : |m-80| ≤ 0.002) (hq : |q-85| ≤ 0.002)
    (hj : |j-11| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (ht : 0 ≤ t) (hu : t ≤ 8) :
    let a := n+m-3*q/2-2*j-t/2
    let f := q+2*j-t
    a + 9*4.14 + max 0 (f-5*(f-m)) ≤ -0.19 ∧
    (t ≤ 0.25 → a + 7*5.34 + max 0 (f-4*(f-m)) ≤ -0.108) := by
  simp only [abs_le] at *
  constructor
  · rcases le_total 0 (q+2*j-t-5*(q+2*j-t-m)) with h|h
    · rw [max_eq_right h]; linarith
    · rw [max_eq_left h]; linarith
  · intro ht'
    rw [max_eq_left (by linarith : q+2*j-t-4*(q+2*j-t-m) ≤ 0)]
    linarith

#print axioms ratio_slice
#print axioms ratio_tail
#print axioms ratio_ramanujan
#print axioms ratio_moment
end B33
