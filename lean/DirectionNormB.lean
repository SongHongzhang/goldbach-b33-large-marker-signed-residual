import Mathlib

namespace B33

theorem bdnmz_sum {ι : Type} (s : Finset ι) (n f : ι → ℝ) :
    (∑ i ∈ s, n i * f i)^2 ≤ (∑ i ∈ s, (n i)^2) * ∑ i ∈ s, (f i)^2 :=
  Finset.sum_mul_sq_le_sq_mul_sq s n f

theorem bdnmz_group {ι : Type} (s : Finset ι) (n : ι → ℝ) (p : ℝ)
    (h : ∀ i ∈ s, 0 ≤ n i) :
    p * ((s.filter (fun i => p < n i)).card : ℝ) ≤ ∑ i ∈ s, n i := by
  rw [mul_comm, ← nsmul_eq_mul, ← Finset.sum_const]
  refine le_trans (b := ∑ i ∈ s.filter (fun j => p < n j), n i) ?_ ?_
  · exact Finset.sum_le_sum fun i hi => (Finset.mem_filter.mp hi).2.le
  · exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun i hi _ => h i hi)

theorem bdnmz_channels (w d u v c b h : ℝ)
    (hh : w ≤ h) (hd : 0 ≤ d) (hu : 0 ≤ u) (hv : 0 ≤ v) (hb : 0 ≤ b) :
    w*d+w*b*(u+v)+c ≤ h*(d+b*(u+v))+c := by
  have hf : 0 ≤ d+b*(u+v) := by positivity
  linarith [mul_le_mul_of_nonneg_right hh hf]

theorem bdnmz_triple (x y z : ℝ) :
    (x+y+z)^2 ≤ 3*(x^2+y^2+z^2) := by
  nlinarith [sq_nonneg (x-y), sq_nonneg (x-z), sq_nonneg (y-z)]

theorem bdnmz_tail (s t : ℝ) (h : 55.99 ≤ s) :
    44-(4*s-149) ≤ (-30.96:ℝ) ∧ (-22+11-11:ℝ) = -22 ∧
    107+4*(5+t)-(4*s-149)/2-12.5 ≤ 77.02+4*t ∧
    107+4*(5+t)-(4*s-149)/2-22 ≤ 67.52+4*t := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdnmz_sum
#print axioms B33.bdnmz_group
#print axioms B33.bdnmz_channels
#print axioms B33.bdnmz_triple
#print axioms B33.bdnmz_tail
