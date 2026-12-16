import Mathlib

namespace B33

theorem bclsz_line {F : Type*} [Field F] (a c x y : F) (h : x*y=a*c) :
    (y-c)*x = -(x-a)*c ∧ (y-c)*a = -(x-a)*y := by
  constructor <;> linear_combination h

theorem bclsz_swap {F : Type*} [Field F] (a c x y b d z w : F)
    (h : x*y=a*c) (j : z*w=b*d) (e : x-a=z-b) (f : y-c=w-d) (ne : x-a ≠ 0) :
    c*z=d*x ∧ y*b=w*a := by
  have r := bclsz_line a c x y h
  have s := bclsz_line b d z w j
  rw [← e, ← f] at s
  constructor
  · apply mul_left_cancel₀ ne
    linear_combination z * r.1 - x * s.1
  · apply mul_left_cancel₀ ne
    linear_combination b * r.2 - a * s.2

theorem bclsz_zero {F : Type*} [Field F] (a c x y t : F) (h : x*y=a*c)
    (hx : x ≠ 0) (ht : t ≠ 0) :
    t*(x-a)+(y-c)/t=0 ↔ x=a ∨ t^2*x=c := by
  have e : (t*(x-a)+(y-c)/t)*(t*x) = (x-a)*(t^2*x-c) := by
    field_simp
    linear_combination h
  rw [← mul_eq_zero_iff_right (mul_ne_zero ht hx), e, mul_eq_zero, sub_eq_zero, sub_eq_zero]

theorem bclsz_slope {F : Type*} [Field F] (r s a c : F)
    (hr : r ≠ 0) (hs : s ≠ 0) (ha : a ≠ 0)
    (e : r*a+c/r=0) (f : s*a+c/s=0) : r=s ∨ r= -s := by
  field_simp at e f
  have h : (r-s)*(r+s)=0 := by
    apply mul_right_cancel₀ ha
    linear_combination e - f
  simpa only [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg] using h

theorem bclsz_fees (s : ℚ) (hs : 54.5 ≤ s) (ht : s ≤ 56) :
    let k := s-16
    38 ≤ k ∧ 2*k < 85 ∧ 4*k-170 ≤ -10 ∧ 8*k-85-22-4*k ≤ 53 ∧
    6*(2*s-107) < 153-2*s-2 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bclsz_line
#print axioms B33.bclsz_swap
#print axioms B33.bclsz_zero
#print axioms B33.bclsz_slope
#print axioms B33.bclsz_fees
