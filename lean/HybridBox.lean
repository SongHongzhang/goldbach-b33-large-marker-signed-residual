import Mathlib

namespace B33

theorem hb_mix {z u v A B : ℝ}
    (hB : 0 ≤ B) (hv : 0 < v) (hA : 0 ≤ A)
    (ha : z ≤ A*v) (hc : z*v^2 ≤ u) (hb : z*u ≤ v*u + B*v) :
    (z-v)^3 ≤ A*B := by
  by_cases hvz : v ≤ z
  · have h : (z-v)*u ≤ B*v := by linarith
    have hx := mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hvz)
    have hleft : (z-v)*v^2 ≤ u := by nlinarith [pow_pos hv 3]
    apply le_of_mul_le_mul_right _ (pow_pos hv 2)
    nlinarith [mul_le_mul_of_nonneg_left hleft (sq_nonneg (z-v)),
    mul_le_mul_of_nonneg_right ha (mul_nonneg hB hv.le), mul_nonneg hB (sq_nonneg v)]
  · have hh : z-v < 0 := by linarith
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sq_nonneg (z-v)) hh.le, mul_nonneg hA hB]

theorem hb_par (r y h d x : ℝ) (hr : 5/16 ≤ r) (hr' : r ≤ 1/3)
    (hy : y = 1-r/2) (hh : h = (11*r+5)/27) (hd : d = r-h) (hx : x = (1+h)/2) :
    0 ≤ d ∧ d ≤ 1/81 ∧ 21/32 ≤ x ∧ x ≤ 5*y/6 ∧
    7*y/3-3*x = -3*d ∧ 2*x-1 = h ∧ 61/200 ≤ h ∧
    h ≤ 1/3 ∧ y ≤ 27/32 ∧ 1-139/200 = (61:ℝ)/200 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem hb_middle (x m y e d : ℝ) (hx : 21/32 ≤ x) (hx' : x ≤ 139/200)
    (hm : 1-d ≤ m) (hy : y ≤ 27/32) (hd : d ≤ 1/81) (he : e ≤ d) :
    y+2*e < 3*(m-x) ∧ 2*y/3 < x-e ∧ x+y/3-1 ≤ -d ∧
    1/3+m-1-1/8 > 1/10 ∧ 1/8 > d := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem hb_three (x u v y b : ℝ) (hx : x ≤ 5*y/6)
    (hu : x-b ≤ u) (hv : v ≤ y-b) (hb : 0 ≤ b) :
    v/2-u ≤ 4*y/3-2*x+2*b/3 ∧
    4*v/3-2*u ≤ 4*y/3-2*x+2*b/3 ∧
    v-8*u/5 ≤ 4*y/3-2*x+2*b/3 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem hb_ab (y x b d : ℝ) (hb : 0 ≤ b)
    (hc : 7*y/3-3*x = -3*d) :
    ((y-x)+(4*y/3-2*x+2*b/3))/3-b ≤ -d := by linarith

theorem hb_high (r : ℝ) (h : r ≤ 1/3) :
    r-61/200 ≤ 13/48-(1-61/200)/3 := by linarith

theorem hb_endpoints :
    (11*(8/25)+5)/27 = (71:ℝ)/225 ∧
    (11*(1/3)+5)/27 = (26:ℝ)/81 ∧
    (11*(5/16)+5)/27 = (5:ℝ)/16 := by norm_num

end B33
#print axioms B33.hb_mix
#print axioms B33.hb_par
#print axioms B33.hb_middle
#print axioms B33.hb_three
#print axioms B33.hb_ab
#print axioms B33.hb_high
#print axioms B33.hb_endpoints
