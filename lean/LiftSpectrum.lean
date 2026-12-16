import Mathlib
namespace B33
open Finset

theorem lift_split {t a : ℝ} (ht : 0 < t) (he : t ≤ a) :
    a ≤ a^24 / t^23 := by
  apply (le_div_iff₀ (by positivity : 0 < t ^ 23)).mpr
  rw [pow_succ' a 23]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le he 23) (ht.le.trans he)

theorem lift_gram {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (∑ i ∈ s, a i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, a i^2 := by
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
    sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a

theorem lift_max {a t : ℝ} (ht : 0 < t) :
    a ≤ t + a^24 / t^23 := by
  rcases le_total t a with h|h
  · exact (lift_split ht h).trans (le_add_of_nonneg_left ht.le)
  · exact h.trans (le_add_of_nonneg_right (by positivity))

theorem lift_shift {x y d : ℝ} (hx : |x-y| ≤ d) :
    |x^2-y^2| ≤ d*(|x|+|y|) := by
  rw [sq_sub_sq, abs_mul, mul_comm]
  exact mul_le_mul hx (abs_add_le _ _) (abs_nonneg _) ((abs_nonneg _).trans hx)

theorem lift_margin {x y q r n : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hr : |r-96| ≤ 0.0001) (hn : |n-32| ≤ 0.0001) :
    let m := x+y
    q-m-5.1+0.001 < -0.098 ∧ 24*7 < 2*q ∧ q-24*7 < -82.99 ∧
      q-m-5.02+0.001 < -0.018 ∧
      q/2-m+q-24*7+23*5.02+0.001 < -4.99 ∧
      q-24*7+23*3 < -13.99 ∧ 7+m-q > 1.999 ∧
      2*m+n-2*r-7 < -6.99 ∧ 14+n+7 < q := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms lift_split
#print axioms lift_gram
#print axioms lift_max
#print axioms lift_shift
#print axioms lift_margin
end B33
