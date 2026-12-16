import Mathlib

namespace B33

variable {F : Type*} [Field F]

theorem pmpr_ratio (a b r x : F) (hr : r ≠ 0) (hx : x ≠ 0) :
    a/x+b/(r*x)=(a*r+b)/(r*x) := by field_simp

theorem pmpr_char (a b r : F) (hr : r ≠ 0) :
    ((a*r+b)/r)*(1+r)=(a*r+b)*(1+r)/r := by field_simp

theorem pmpr_pair (a h k m n : F) (hh : h ≠ 0) (hk : k ≠ 0)
    (hm : m ≠ 0) (hn : n ≠ 0) :
    (a/m+a/n)/h-(a/m+a/n)/k =
    a*(1/h-1/k)/m+a*(1/h-1/k)/n := by field_simp

theorem pmpr_pm (h k : F) (he : h^2=k^2) : h=k ∨ h= -k := by
  have hz : (h-k)*(h+k) = 0 := by linear_combination he
  rcases mul_eq_zero.mp hz with h'|h'
  · exact Or.inl (sub_eq_zero.mp h')
  · exact Or.inr (eq_neg_of_add_eq_zero_left h')

theorem pmpr_off (d t H : ℝ) (hd : 0 ≤ d)
    (hH : 0 ≤ H) (he : t ≤ d*H^2) :
    Real.sqrt d * Real.sqrt t ≤ d*H := by
  rw [← Real.sqrt_mul hd, Real.sqrt_le_iff]
  exact ⟨mul_nonneg hd hH, by nlinarith [mul_le_mul_of_nonneg_left he hd]⟩

theorem pmpr_cross (a b : ℝ) :
    2*a*b ≤ a^2+b^2 := by nlinarith [sq_nonneg (a-b)]

theorem pmpr_scales :
    (58.0005+0.02-(84.9999-11.0001) : ℚ) < -15.97 ∧
    (1.5*85.0001+0.01-2*(84.9999-11.0001) : ℚ) < -20.48 ∧
    (58-10.14 : ℚ) = 47.86 ∧ (58-5.07 : ℚ) = 52.93 ∧
    (16.3-10.14 : ℚ) = 6.16 ∧ (16.3-5.07 : ℚ) = 11.23 := by norm_num

end B33

#print axioms B33.pmpr_ratio
#print axioms B33.pmpr_char
#print axioms B33.pmpr_pair
#print axioms B33.pmpr_pm
#print axioms B33.pmpr_off
#print axioms B33.pmpr_cross
#print axioms B33.pmpr_scales
