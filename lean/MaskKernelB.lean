import Mathlib

namespace B33

theorem bsmkz_partition {ι : Type} (s : Finset ι) (a : ι → ℝ)
    (h : ∀ i ∈ s, 0 ≤ a i) : ∑ i ∈ s, (a i)^2 ≤ (∑ i ∈ s, a i)^2 := by
  have e : ∀ i ∈ s, (a i)^2 ≤ a i * ∑ j ∈ s, a j := by
    intro i hi
    rw [sq]
    exact mul_le_mul_of_nonneg_left (Finset.single_le_sum h hi) (h i hi)
  calc
    _ ≤ ∑ i ∈ s, a i * ∑ j ∈ s, a j := Finset.sum_le_sum e
    _ = _ := by rw [← Finset.sum_mul, sq]

theorem bsmkz_classes {ι : Type} (s : Finset ι) (a b : ι → ℝ) (x y : ℝ)
    (ha : ∑ i ∈ s, a i^2 ≤ x) (hb : ∑ i ∈ s, b i^2 ≤ y) :
    (∑ i ∈ s, a i*b i)^2 ≤ x*y := by
  refine (Finset.sum_mul_sq_le_sq_mul_sq s a b).trans ?_
  exact mul_le_mul ha hb (by positivity) (le_trans (by positivity) ha)

theorem bsmkz_complement (a b c d : ℂ) :
    (1-a)*(1-b)*(1-c)*(1-d) =
    (1-a-b+a*b)*(1-c-d+c*d) := by ring

theorem bsmkz_recursion (a b z : ℂ) (hz : ‖z‖ = 1) :
    ‖a+z*b‖^2+‖a-z*b‖^2 = 2*(‖a‖^2+‖b‖^2) := by
  rw [parallelogram_law_with_norm ℝ a (z*b), norm_mul, hz]
  ring

theorem bsmkz_rank (q u v : ℝ) :
    (q*u*v)^2/(q*u*v) = q*u*v := by
  by_cases h : q*u*v = 0
  · rw [h]; norm_num
  · field_simp

theorem bsmkz_caps (s : ℝ) (lo : 5599/100 ≤ s) :
    20 - (4*s-149)/2 - 22/8 ≤ -(2023/100) ∧
    39 - (4*s-149)/2 - 22 ≤ -(2048/100) ∧
    (39-22:ℝ) = 17 ∧ (2*39:ℝ) < 107 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bsmkz_partition
#print axioms B33.bsmkz_classes
#print axioms B33.bsmkz_complement
#print axioms B33.bsmkz_recursion
#print axioms B33.bsmkz_rank
#print axioms B33.bsmkz_caps
