import Mathlib

namespace B33

theorem btrp_cancel (m b a f : ℂ) (hb : b ≠ 0) (hf : f ≠ 0) :
    m*a - (a/b*m/f) * (b*f) = 0 := by field_simp; ring

theorem btrp_two (p v : ℂ) (hp : p-1 ≠ 0) (hv : v-1 ≠ 0) :
    1/((p-1)*(v-1)) = (1/(p-1))*(1/(v-1)) := by field_simp

theorem btrp_energy (z : ℂ) (r : ℝ) (hr : r ≠ 0) :
    ‖z / (r : ℂ)‖^2 * r = ‖z‖^2 / r := by
  rw [norm_div, Complex.norm_real, Real.norm_eq_abs, div_pow, sq_abs]
  field_simp

theorem btrp_floor (j d f t : ℝ) (hj : 0 < j) (hd : 0 < d)
    (hf : 0 < f) (ht : 0 < t) (h : j*d*f ≤ 81*t) :
    2/(1000*t) < 1/(j*d*f) := by
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  linarith

theorem btrp_budget (u : ℚ) (h : 22 ≤ u) (k : u ≤ 26) :
    21-u+2*0.01 < -2*0.23 ∧ -10.5+2*0.01 < (-2*0.23 : ℚ) ∧
    u-26.5+0.01 < -2*0.23 ∧ 3*u > 50.5 := by
  constructor
  · linarith
  constructor
  · norm_num
  constructor <;> linarith

end B33

#print axioms B33.btrp_cancel
#print axioms B33.btrp_two
#print axioms B33.btrp_energy
#print axioms B33.btrp_floor
#print axioms B33.btrp_budget
