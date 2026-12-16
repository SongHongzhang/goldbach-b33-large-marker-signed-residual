import Mathlib

namespace B33

theorem flsp_lock (a t b v u : ℤ) (h : u ∣ a*v-b*t)
    (hs : |a*v-b*t| < |u|) : a*v=b*t := by
  by_contra hne
  exact (not_le.mpr hs) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hne))
    (by obtain ⟨k,hk⟩ := h; exact ⟨|k|, by rw [hk,abs_mul]⟩))

theorem flsp_variance (x y L : ℝ) (hx : 0 ≤ x) (h : x ≤ L)
    (hy : |y| ≤ x) : y^2 ≤ L*x := by
  calc
    y^2 = |y| * |y| := by rw [←sq, sq_abs]
    _ ≤ x*x := mul_self_le_mul_self (abs_nonneg _) hy
    _ ≤ L*x := mul_le_mul_of_nonneg_right h hx

theorem flsp_window (d t e : ℝ) (h : 0 ≤ e) (h₁ : |t| ≤ e/2)
    (h₂ : 1-e-|t| ≤ d) (h₃ : d ≤ 1-e+|t|) :
    1-2*e ≤ d ∧ d ≤ 1 := by constructor <;> linarith

theorem flsp_rotate (x y d t : ℝ) (h : x^2+y^2=1) (ht : d^2+t^2=1) :
    (d*x-t*y)^2+(d*y+t*x)^2=1 ∧
    (d*x+t*y)^2+(d*y-t*x)^2=1 := by
  constructor <;> linear_combination (d^2+t^2)*h+ht

theorem flsp_size (d t e : ℝ) (h : 1-2*e ≤ d) (ht : d^2+t^2=1) :
    t^2 ≤ 4*e := by nlinarith [sq_nonneg (d-1)]

theorem flsp_average (x y d t : ℝ) :
    ((d*x-t*y)+(d*x+t*y))/2 = d*x := by ring

theorem flsp_gain (x y : ℝ) :
    y^2/4 ≤ ((x+y/2)^2+(x-y/2)^2)/2 := by nlinarith [sq_nonneg x]

theorem flsp_exp :
    ((5.301-3)/2-3 : ℚ) < -1.84 ∧
    (3-5.07 : ℚ) < -2 ∧
    (1/4+1/2 : ℚ) < 1 ∧
    (4/3 : ℚ) < 2 := by norm_num

end B33

#print axioms B33.flsp_lock
#print axioms B33.flsp_variance
#print axioms B33.flsp_window
#print axioms B33.flsp_rotate
#print axioms B33.flsp_size
#print axioms B33.flsp_average
#print axioms B33.flsp_gain
#print axioms B33.flsp_exp
