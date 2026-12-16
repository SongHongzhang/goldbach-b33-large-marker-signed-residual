import Mathlib

namespace B33

theorem pyr_shift (x h j : ℂ) :
    1+x+(j+x+2*h) = 1+j+2*h+2*x ∧
    j-(j+x+2*h)-x = -2*x-2*h ∧
    j-(j+x+2*h)+x = -2*h := by
  constructor
  · ring
  constructor <;> ring

theorem pyr_scale (Y R r T : ℝ) (ht : T ≠ 0) :
    (Y*R/T)*(R*r/T) = Y*R^2*r/T^2 := by
  field_simp

theorem pyr_pair (U V R T L S : ℝ) :
    (L/S)^2*(R/T)^2*U*V =
      (L/T)^2*(R/S)^2*U*V := by
  rw [div_pow, div_pow, div_pow, div_pow]
  ring

theorem pyr_poles (x : ℂ) (m : ℕ) (hm : m ∈ Finset.Icc 1 19) (hx : x = m) :
    (∏ r ∈ Finset.Icc 1 19, (((r : ℕ) : ℂ) - x))^2 = 0 := by
  rw [Finset.prod_eq_zero hm (by rw [hx, sub_self]), zero_pow (by decide : (2:ℕ) ≠ 0)]

theorem pyr_range :
    (20.8 + 16.301 - 54 : ℚ) = -16.899 ∧
    (10.41 + 16.301 - 27 : ℚ) = -0.289 ∧
    (2*85.0001 - 74.6997 + 2*16.302 : ℚ) < 130 ∧
    (130 - 2*12.25*16.899 : ℚ) < -280 := by norm_num

theorem pyr_hole (k d : ℝ) (h : 450 ≤ 2*k*d) :
    130 - 4*k*(d/2) ≤ -320 := by linarith

end B33

#print axioms B33.pyr_shift
#print axioms B33.pyr_scale
#print axioms B33.pyr_pair
#print axioms B33.pyr_poles
#print axioms B33.pyr_range
#print axioms B33.pyr_hole
