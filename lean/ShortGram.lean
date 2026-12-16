import Mathlib
namespace B33
open Finset

theorem gram_pair (a b x y : ℝ) :
    2 * (x * a) * (y * b) ≤ x^2 * b^2 + y^2 * a^2 := by
  nlinarith [sq_nonneg (x*b-y*a)]

theorem gram_rows {ι : Type*} (s : Finset ι) (x a : ι → ℝ) (H : ι → ι → ℝ)
    (h : ∀ i j, 0 ≤ H i j) (hs : ∀ i j, H i j = H j i)
    (R : ℝ) (hr : ∀ i ∈ s, ∑ j ∈ s, a j ^ 2 * H i j ≤ R) :
    ∑ i ∈ s, ∑ j ∈ s, x i * a i * (x j * a j) * H i j ≤
      (∑ i ∈ s, x i ^ 2) * R := by
  let T := fun i j => x i ^ 2 * (a j ^ 2 * H i j)
  have hT : ∑ i ∈ s, ∑ j ∈ s, T i j ≤ (∑ i ∈ s, x i ^ 2) * R := by
    rw [sum_mul]
    refine sum_le_sum fun i hi => ?_
    simp only [T, ← mul_sum]
    exact mul_le_mul_of_nonneg_left (hr i hi) (sq_nonneg _)
  have hc : ∑ i ∈ s, ∑ j ∈ s, T j i = ∑ i ∈ s, ∑ j ∈ s, T i j := sum_comm
  have hh : 2 * (∑ i ∈ s, ∑ j ∈ s, x i * a i * (x j * a j) * H i j) ≤
      (∑ i ∈ s, ∑ j ∈ s, T i j) + ∑ i ∈ s, ∑ j ∈ s, T j i := by
    simp only [mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    dsimp [T]
    rw [hs j i]
    nlinarith [mul_le_mul_of_nonneg_right (gram_pair (a i) (a j) (x i) (x j)) (h i j)]
  linarith

theorem gram_threshold {t a : ℝ} (ht : 0 < t) (ha : t ≤ a) :
    a^66 * t^1559 ≤ (a^25)^65 := by
  rw [← pow_mul, show 25 * 65 = 66 + 1559 by decide, pow_add]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le ha _) (by positivity)

theorem gram_budget {m q : ℝ} (hm : |m-80| ≤ 0.0002) (hq : |q-85| ≤ 0.0001) :
    q-m-5.005+0.001 < -0.0036 ∧
    q/2-m+q-25*6.71+24*5.005+0.001 < -0.128 ∧
    33*5.01 < 2*q ∧ 25*6.63 < 2*q ∧ q-m < 5.01 ∧
    q-m-5.003+0.001 < -0.0016 ∧ q-25*6.63+24*3 < -8.74 ∧
    (65*(q-25*6.63) + 1559*5.003 - 32*q + 33*5.01)/66 + 0.001 < -0.05 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith
#print axioms gram_pair
#print axioms gram_rows
#print axioms gram_threshold
#print axioms gram_budget
end B33
