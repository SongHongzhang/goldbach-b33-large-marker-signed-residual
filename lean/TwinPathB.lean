import Mathlib

namespace B33

theorem btwopath_group {ι : Type*} [Fintype ι] {E : Type*}
    [NormedAddCommGroup E] (x : ι → E) :
    ‖∑ i, x i‖ ^ 2 ≤ (Fintype.card ι : ℝ) * ∑ i, ‖x i‖ ^ 2 := by
  calc
    _ ≤ (∑ i, ‖x i‖)^2 := by
      gcongr
      exact norm_sum_le _ _
    _ ≤ _ := by
      simpa using Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : ι => (1:ℝ))
        (fun i => ‖x i‖)

theorem btwopath_row {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    (r : ℝ) (h : ∀ i ∈ s, |b i| ≤ r * |a i|) :
    ∑ i ∈ s, (b i)^2 ≤ r^2 * ∑ i ∈ s, (a i)^2 := by
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  have t := pow_le_pow_left₀ (abs_nonneg (b i)) (h i hi) 2
  simpa only [mul_pow, sq_abs] using t

theorem btwopath_absorb (x a d : ℝ) (n : ℕ) (hn : 1 ≤ n)
    (hx : 0 < x) (h : x^n ≤ a+d*x^(n-1)) :
    x ≤ 2*d ∨ x^n ≤ 2*a := by
  by_cases t : x ≤ 2*d
  · exact Or.inl t
  right
  have e : x^(n-1)*x = x^n := by rw [← pow_succ, Nat.sub_add_cancel hn]
  have v := mul_lt_mul_of_pos_left (lt_of_not_ge t) (pow_pos hx (n-1))
  nlinarith

theorem btwopath_cost (d l : ℝ) (hd : d ≤ 53.701) (hl : l ≤ 11) :
    (d+2*l)/20000 < 0.0038 ∧
    (1.98:ℝ)/4-0.95/2-0.0038 > 0.006 ∧
    (0.015:ℝ)-0.01/2-0.0038 > 0.006 ∧
    (0.25:ℝ)/6-0.0038 > 0.006 := by
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.btwopath_group
#print axioms B33.btwopath_row
#print axioms B33.btwopath_absorb
#print axioms B33.btwopath_cost
