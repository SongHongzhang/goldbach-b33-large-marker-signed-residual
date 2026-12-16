import Mathlib

namespace B33

open Finset

theorem spread_pairs {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (t : Finset (ι × ι)) (ht : t ⊆ s ×ˢ s) :
    (∑ z ∈ t, f z.1 * f z.2)^2 ≤ (t.card : ℝ) * (∑ i ∈ s, f i ^ 2)^2 := by
  have h := sum_mul_sq_le_sq_mul_sq t (fun _ => (1 : ℝ))
    (fun z => f z.1 * f z.2)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at h
  apply h.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply (sum_le_sum_of_subset_of_nonneg ht (fun i _ _ => sq_nonneg (f i.1 * f i.2))).trans
  rw [sum_product, sq (∑ i ∈ s, f i ^ 2), sum_mul_sum]
  simp only [mul_pow, le_refl]

theorem spread_variance {ι : Type*} (s : Finset ι) (p : ι → ℝ) {u : ℝ}
    (h : ∑ i ∈ s, p i = 1) :
    ∑ i ∈ s, (p i - u)^2 = (∑ i ∈ s, p i^2) - 2*u + s.card * u^2 := by
  simp_rw [show ∀ x : ℝ, (x-u)^2 = x^2 - 2*u*x + u^2 by intro x; ring]
  rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, h, sum_const, nsmul_eq_mul]
  ring

theorem spread_support {ι : Type*} (s : Finset ι) (p : ι → ℝ) (u : ℝ) :
    (∑ i ∈ s, |p i-u|)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (p i-u)^2 := by
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, sq_abs] using
    sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) (fun i => |p i-u|)

theorem spread_scales {x y q j d n r : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hj : |j-11| ≤ 0.0001)
    (hr : |r-96| ≤ 0.0001) (hn : |n-32| ≤ 0.0001) (hd : d ≤ 7) :
    let t := x+y-2*(j+d)
    2*(x+y) < 2*q ∧ q-2*t < -2.99 ∧ q-2*(x+y-2*j) < -30.99 ∧
    2*n+20.8 < 84.9 ∧ 84.9-q < -0.099 ∧
    2*(x+y)+n-2*r < 0.001 ∧ x+y+2*n-1.5*r < 0.001 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms spread_pairs
#print axioms spread_variance
#print axioms spread_support
#print axioms spread_scales

end B33
