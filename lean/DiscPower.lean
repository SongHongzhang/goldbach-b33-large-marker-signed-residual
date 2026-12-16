import Mathlib

namespace B33

theorem dp_filter (m d j : ℕ) (C : ℂ) (h : j < m → C = 0) :
    (if d+j=m then C else 0) = if d=0 ∧ j=m then C else 0 := by
  by_cases hj : j < m
  · simp [h hj]
  have : d+j=m ↔ d=0 ∧ j=m := by omega
  simp only [this]

theorem dp_extract (m D J : ℕ) (C : ℕ → ℕ → ℂ)
    (low : ∀ d j, j < m → C d j = 0) (hm : m < J) :
    (∑ d ∈ Finset.range (D+1), ∑ j ∈ Finset.range J,
      if d+j=m then C d j else 0) = C 0 m := by
  have filt (d j : ℕ) := dp_filter m d j (C d j) (low d j)
  simp_rw [filt, ite_and]
  simp [Finset.sum_ite_irrel, hm]

theorem dp_zero (c : ℂ) :
    (c-c+c-c)/4=0 ∧ (c+c-c-c)/4=0 ∧ (c-c-c+c)/4=0 := by
  refine ⟨?_,?_,?_⟩ <;> ring

theorem dp_odd (a b c d w : ℂ) :
    let P := fun (s t z : ℂ) => a+b*s+c*t+d*z*s*t
    let proj := fun z => (P 1 1 z-P 1 (-1) z-P (-1) 1 z+P (-1) (-1) z)/4
    proj w+proj (-w)=0 := by
  dsimp
  ring

theorem dp_sign (a : ℝ) (k : ℕ) :
    a^k*a^k = a^(2*k) ∧ (-1:ℝ)^k*(-1)^k=1 := by
  constructor
  · rw [← pow_add, two_mul]
  · rw [← mul_pow, neg_mul_neg, one_mul, one_pow]

theorem dp_small (a b : ℝ) (k : ℕ) (h : |a| ≤ b) :
    a^(2*k) ≤ b^(2*k) := by
  rw [← Even.pow_abs (even_two_mul k) a]
  exact pow_le_pow_left₀ (abs_nonneg a) h _

theorem dp_margin :
    (20.8:ℚ)-27 = -6.2 ∧
    (27:ℚ)+2*(27-1.9)-1.9-0.07-130 < -50 ∧
    (16.311:ℚ)+10.4-27 < -0.28 := by norm_num

end B33

#print axioms B33.dp_filter
#print axioms B33.dp_extract
#print axioms B33.dp_zero
#print axioms B33.dp_odd
#print axioms B33.dp_sign
#print axioms B33.dp_small
#print axioms B33.dp_margin
