import Mathlib

namespace B33

open Finset

theorem column_sym {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    (b : ι → ι → ℝ) (h : ∀ i ∈ s, ∀ j ∈ s, b i j = b j i) :
    (∑ i ∈ s, ∑ j ∈ s, b i j * a j) =
    ∑ i ∈ s, ∑ j ∈ s, b i j * a i := by
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  rw [h j hj i hi]

theorem column_degree {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    (b : ι → ι → ℝ) (h : ∀ i ∈ s, ∀ j ∈ s, b i j = b j i)
    (hb : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ b i j)
    {d : ℝ} (hd : ∀ i ∈ s, ∑ j ∈ s, b i j ≤ d) :
    (∑ i ∈ s, ∑ j ∈ s, b i j * (a i * a j)) ≤ d * ∑ i ∈ s, a i ^ 2 := by
  have h1 : (∑ i ∈ s, ∑ j ∈ s, b i j * (a i ^ 2)) ≤ d * ∑ i ∈ s, a i ^ 2 := by
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hd i hi) (sq_nonneg _)
  have h2 : (∑ i ∈ s, ∑ j ∈ s, b i j * (a j ^ 2)) ≤ d * ∑ i ∈ s, a i ^ 2 :=
    (column_sym s (fun i => a i ^ 2) b h).trans_le h1
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < 2 by norm_num)
  apply le_trans _ (show _ ≤ 2 * (d * ∑ i ∈ s, a i ^ 2) from
    (add_le_add h1 h2).trans_eq (two_mul _).symm)
  rw [mul_sum, ← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  rw [mul_sum, ← sum_add_distrib]
  apply sum_le_sum
  intro j hj
  nlinarith [mul_nonneg (hb i hi j hj) (sq_nonneg (a i - a j))]

theorem column_scale {q j m c : ℝ} (hq : 0 < q) (hj : 0 < j)
    (hm : 0 < m) :
    c * j * ((q*j^2)^2/m/j^2) / (q^2*j^3) = c/m := by
  field_simp

theorem column_restrict {q j d : ℝ} (hq : 0 < q) (hj : 0 < j)
    (hd : 0 < d) : q*(j/d)^2/(q*j^2) = 1/d^2 := by
  field_simp

theorem column_sparse {m n q j : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002) :
    2*n+j+4.8 < 79.9 ∧ 79.9-m+7*0.002 ≤ -0.08 ∧
    2*j+2*n-6.1-m+7*0.002 ≤ -0.07 ∧ m < q := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms column_sym
#print axioms column_degree
#print axioms column_scale
#print axioms column_restrict
#print axioms column_sparse
end B33
