import Mathlib

namespace B33

theorem brsvz_center {ι : Type} (s : Finset ι) (f : ι → ℝ) (μ : ℝ)
    (h : ∑ i ∈ s, f i = (s.card : ℝ)*μ) :
    ∑ i ∈ s, (f i - μ)^2 ≤ ∑ i ∈ s, (f i)^2 := by
  simp_rw [sub_sq]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const,
    nsmul_eq_mul, ← Finset.sum_mul, ← Finset.mul_sum, h]
  nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) s.card) (sq_nonneg μ)]

theorem brsvz_spacing (a b q r : ℤ) (hq : 0 < q) (hr : 0 < r)
    (h : a*r ≠ b*q) :
    1 ≤ |(a:ℝ)/q - (b:ℝ)/r| * (q*r) := by
  have h1 : (1:ℝ) ≤ |(a:ℝ)*r - b*q| := by
    exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr h)
  have h2 : (0:ℝ) < q := by exact_mod_cast hq
  have h3 : (0:ℝ) < r := by exact_mod_cast hr
  rw [div_sub_div _ _ h2.ne' h3.ne', abs_div,
    abs_of_pos (mul_pos h2 h3), div_mul_cancel₀ _ (mul_pos h2 h3).ne']
  simpa [mul_comm] using h1

theorem brsvz_remove (x y c z : ℝ) (h : x ≤ c + y)
    (hy : y^2 ≤ z) (hc : c ≤ x/2) (hx : 0 ≤ x) :
    x^2/4 ≤ z := by
  have h' : x/2 ≤ y := by linarith
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ x/2) h' 2]

theorem brsvz_sample :
    (176-2*11:ℝ) = 154 ∧ (2*85-154:ℝ) = 16 ∧ (16-85:ℝ) = -69 := by norm_num

theorem brsvz_budget (s δ : ℝ) (hs : 55.99 ≤ s) (hd : δ < 3.5) :
    10+2*δ < (4*s-149)/4 ∧
    -69-(4*s-149)/2+4*(5+δ) ≤ -86.48+4*δ ∧
    176-69-(4*s-149)/2+4*(5+δ) = 107-(4*s-149)/2+20+4*δ := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.brsvz_center
#print axioms B33.brsvz_spacing
#print axioms B33.brsvz_remove
#print axioms B33.brsvz_sample
#print axioms B33.brsvz_budget
