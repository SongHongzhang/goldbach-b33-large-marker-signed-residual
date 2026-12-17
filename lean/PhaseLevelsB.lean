import Mathlib

namespace B33

theorem bphsz_line {F : Type*} [Field F] (a c x y z : F) (hc : c ≠ 0) :
    a*x+c*y = z ↔ y = -(a/c)*x+z/c := by
  rw [show -(a/c)*x+z/c = (z-a*x)/c by ring, eq_div_iff hc]
  constructor <;> intro h <;> linear_combination h

theorem bphsz_ratio {F : Type*} [Field F] (i l r : F)
    (hi : i ≠ 0) (hl : l ≠ 0) (hr : r ≠ 0) (hn : r-l ≠ 0) :
    (1/i-1/l)/(1/l-1/r) = (l-i)*r/((r-l)*i) := by
  rw [show 1/l-1/r = (r-l)/(l*r) by field_simp, div_div_eq_mul_div]
  field_simp

theorem bphsz_recover {F : Type*} [Field F] (i l m r t : F)
    (hi : i ≠ 0) (hr : r ≠ 0) (ht : 1+t ≠ 0)
    (h : (l-i)*r=t*((r-l)*i)) (k : (m-i)*r=t*((r-m)*i)) :
    l = m := by
  apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero ht hi) hr)
  linear_combination m*h - l*k

theorem bphsz_buckets (A B L x y : ℝ) :
    (x^2*A)*(x*A)^2*(y^2*B)^2*L^3 = x^4*y^4*A^3*B^2*L^3 := by ring

theorem bphsz_incidence (A B L : ℝ) (ha : 0 ≤ A) (hl : 0 ≤ L) (hab : A ≤ B)
    (h : L^3 ≤ A*B^2) :
    (A*L)^4 ≤ A^3*B^2*L^3 := by
  have h1 : A*L ≤ B^2 := by
    by_cases k : L ≤ B
    · simpa only [sq] using mul_le_mul hab k hl (ha.trans hab)
    have h2 : B^2 ≤ L^2 := by nlinarith
    have h3 : L^3 ≤ A*L^2 := h.trans (mul_le_mul_of_nonneg_left h2 ha)
    nlinarith [mul_pos (show 0 < L-A by linarith) (show 0 < L^2 by nlinarith)]
  nlinarith only [mul_le_mul_of_nonneg_left h1 (show 0 ≤ A^3*L^3 by positivity)]

theorem bphsz_range (s : ℝ) (lo : 5599/100 ≤ s) (hi : s ≤ 56) :
    3*(129-2*s) < 85 ∧
    (4*s-149)/2 + (129-2*s) = 109/2 ∧
    3*(129-2*s) + (4*s-149) + 28 < 170 ∧
    (3*(4*s-149)/2+3*(129-2*s)-3*(55/2))/4 = 81/4 ∧
    (4*s-149)/2 - 4*(2*s-107) ≥ 35/2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bphsz_line
#print axioms B33.bphsz_ratio
#print axioms B33.bphsz_recover
#print axioms B33.bphsz_buckets
#print axioms B33.bphsz_incidence
#print axioms B33.bphsz_range
