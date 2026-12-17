import Mathlib

namespace B33

theorem bivlz_hyperbola {F : Type*} [Field F] (x y a b : F)
    (hx : x ≠ 0) (hy : y ≠ 0) :
    a/x + b/y = 1 ↔ (x-a)*(y-b) = a*b := by
  field_simp
  constructor <;> intro h <;> linear_combination -h

theorem bivlz_slope {F : Type*} [Field F] (x y a b : F)
    (hx : x ≠ 0) (hy : y ≠ 0) :
    a/x + b/y = 0 ↔ a*y + b*x = 0 := by
  field_simp
  rw [mul_zero]

theorem bivlz_det {F : Type*} [Field F] (x y u v a b t : F) :
    (x-a)*(v-b)-(y-b)*(u-a) = t ↔
    (x-a)*v-(y-b)*u = t + (x-a)*b-(y-b)*a := by
  constructor <;> intro h <;> linear_combination h

theorem bivlz_mask (x y a b d : ℝ) (ha : a ≤ d*x) (hb : b ≤ d*y)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    a*x+b*y ≤ d*(x^2+y^2) := by
  nlinarith [mul_le_mul_of_nonneg_right ha hx, mul_le_mul_of_nonneg_right hb hy]

theorem bivlz_weight (d h z : ℝ) (hd : 0 < d) (hh : 0 < h)
    (hz : 0 < z) (hi : d ≤ z/h) :
    d^2*(1+d*h/z)*(1+h/d) ≤ 2*(d^2+d*h) := by
  have e : d*h/z ≤ 1 := (div_le_one hz).mpr ((le_div_iff₀ hh).mp hi)
  calc
    _ ≤ d^2*2*(1+h/d) := by gcongr; linarith
    _ = _ := by field_simp

theorem bivlz_sizes (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let a := 129-2*s
    a-2*11.4 ≤ -5.78 ∧ 11-a ≤ -6 ∧ a/2 < 11 ∧
    5.5+11.4-11+0.1 ≤ a-11 ∧ 2*(11-0.9) > 4*(2*s-107) := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bivlz_hyperbola
#print axioms B33.bivlz_slope
#print axioms B33.bivlz_det
#print axioms B33.bivlz_mask
#print axioms B33.bivlz_weight
#print axioms B33.bivlz_sizes
