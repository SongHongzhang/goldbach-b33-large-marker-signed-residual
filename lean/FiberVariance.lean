import Mathlib

namespace B33
open Finset

theorem fv_coset {j s u x y c n k : ℤ} (hj : j ≠ 0)
    (hs : s = 1+j*c) (he : (u+j*y) - s*(u+j*x) = j*n*k) :
    y-s*x-c*u = n*k := by
  apply mul_left_cancel₀ hj
  linear_combination he + u * hs

theorem fv_variance {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (a b : ℝ) (ha : ∑ i ∈ s, (f i - a) = 0) :
    ∑ i ∈ s, (f i - a)^2 ≤ ∑ i ∈ s, (f i - b)^2 := by
  have h : ∑ i ∈ s, (f i-b)^2 =
      ∑ i ∈ s, ((f i-a)^2 + 2*(a-b)*(f i-a) + (a-b)^2) := by
    apply sum_congr rfl
    intro i _
    ring
  rw [h, sum_add_distrib, sum_add_distrib, ← mul_sum, ha, mul_zero, add_zero]
  exact le_add_of_nonneg_right (sum_nonneg fun _ _ => sq_nonneg _)

theorem fv_center (a b t : ℝ) :
    a*b = (a-t)*(b-t) + t*a + t*b - t^2 := by ring

theorem fv_shift {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    (h : ∑ i ∈ s, a i ^ 2 = ∑ i ∈ s, b i ^ 2) :
    ∑ i ∈ s, a i * b i ≤ ∑ i ∈ s, a i ^ 2 := by
  have ha : ∑ i ∈ s, (a i-b i)^2 = ∑ i ∈ s, (a i^2+b i^2-2*(a i*b i)) := by
    exact sum_congr rfl (fun _ _ => by ring)
  have hb := sum_nonneg (s := s) (fun i _ => sq_nonneg (a i-b i))
  rw [ha, sum_sub_distrib, sum_add_distrib, ← mul_sum] at hb
  linarith

theorem fv_cost {q j t w z : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    let h := q-j
    let n := w+2*j+2*q-t+z
    n < 2*h ∧ z+h-n < -5.99 ∧ q > n ∧
      z+38.3+z+h-3*n/2+(q-n)/2 < -5.19 ∧
      38.3+z ≥ 33.1 ∧
      z+40.8+z/2+h-3*n/2 < -5.19 ∧ 40.8+z/2 ≥ 38.2 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms fv_coset
#print axioms fv_variance
#print axioms fv_center
#print axioms fv_shift
#print axioms fv_cost
end B33
