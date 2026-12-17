import Mathlib

namespace B33

theorem bmidgraph_split {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → κ → ℝ) (x : ι → ℝ) (y : κ → ℝ) (d : ℝ)
    (ha : ∀ i j, 0 ≤ a i j) (hr : ∀ i, ∑ j, a i j ≤ d)
    (hc : ∀ j, ∑ i, a i j ≤ d) :
    2 * (∑ i, ∑ j, a i j * x i * y j) ≤
      d * (∑ i, x i ^ 2) + d * (∑ j, y j ^ 2) := by
  calc
    _ ≤ ∑ i, ∑ j, (a i j * x i ^ 2 + a i j * y j ^ 2) := by
      simp only [Finset.mul_sum]
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      nlinarith [mul_nonneg (ha i j) (sq_nonneg (x i - y j))]
    _ ≤ _ := by
      simp only [Finset.sum_add_distrib]
      apply add_le_add
      · rw [Finset.mul_sum]
        refine Finset.sum_le_sum fun i _ => ?_
        rw [← Finset.sum_mul]
        exact mul_le_mul_of_nonneg_right (hr i) (sq_nonneg _)
      · rw [Finset.sum_comm, Finset.mul_sum]
        refine Finset.sum_le_sum fun j _ => ?_
        rw [← Finset.sum_mul]
        exact mul_le_mul_of_nonneg_right (hc j) (sq_nonneg _)

theorem bmidgraph_sign (x y : ℂ) :
    (x+y)*star (x+y)+(x-y)*star (x-y) = 2*(x*star x + y*star y) := by
  rw [star_add, star_sub]
  ring

theorem bmidgraph_union (c d : ℝ) (hc : c=0 ∨ c=1) (hd : d=0 ∨ d=1) :
    c+d-c*d = if c=1 ∨ d=1 then 1 else 0 := by
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> norm_num

theorem bmidgraph_cost :
    (0.95:ℝ)+0.02-2*0.495 ≤ -0.02 ∧
    (0.02:ℝ)-2*0.015 ≤ -0.01 ∧ (0.25:ℝ)/6>0.005 := by norm_num

end B33

#print axioms B33.bmidgraph_split
#print axioms B33.bmidgraph_sign
#print axioms B33.bmidgraph_union
#print axioms B33.bmidgraph_cost
