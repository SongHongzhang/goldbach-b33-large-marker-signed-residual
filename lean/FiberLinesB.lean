import Mathlib

namespace B33

theorem bfllz_refine {ι : Type} (s : Finset ι) (f : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    ∑ i ∈ s, (f i)^2 ≤ (∑ i ∈ s, f i)^2 := by
  rw [sq, Finset.sum_mul]
  exact Finset.sum_le_sum fun i hi => by
    rw [sq]
    exact mul_le_mul_of_nonneg_left (Finset.single_le_sum hf hi) (hf i hi)

theorem bfllz_recover (m f d : ℝ) (hm : 0 ≤ m) (hf : m ≤ 2*f)
    (h : f^2 ≤ d) : m^2 ≤ 4*d := by
  nlinarith [pow_le_pow_left₀ hm hf 2]

theorem bfllz_incidence {ι : Type} (s : Finset ι) (m u a : ι → ℝ)
    (h : ∀ i ∈ s, a i ≤ 2*u i*m i)
    (ha : 0 ≤ ∑ i ∈ s, a i) :
    (∑ i ∈ s, a i)^2 ≤ 4 * (∑ i ∈ s, (u i)^2) * ∑ i ∈ s, (m i)^2 := by
  have hb := Finset.sum_le_sum h
  simp_rw [mul_assoc] at hb
  rw [← Finset.mul_sum] at hb
  have hc := Finset.sum_mul_sq_le_sq_mul_sq s u m
  nlinarith [pow_le_pow_left₀ ha hb 2]

theorem bfllz_marginal (c : ℝ) (hc : 74.96 ≤ c) :
    22+(2*c-44) = 2*c-22 ∧ 22+c ≤ 2*c-22 ∧
    (c+(2*c-22))/2 = 1.5*c-11 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bfllz_fee (s : ℝ) (h : s ≤ 56) :
    2*s-107 < 11 ∧ 2*(2*s-107) < 11 := by constructor <;> linarith

end B33

#print axioms B33.bfllz_refine
#print axioms B33.bfllz_recover
#print axioms B33.bfllz_incidence
#print axioms B33.bfllz_marginal
#print axioms B33.bfllz_fee
