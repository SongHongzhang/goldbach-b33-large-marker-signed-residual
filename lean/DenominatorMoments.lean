import Mathlib

namespace B33

theorem dm_split {e f r : ℝ} (he : e ≠ 0) (hr : r ≠ 0) :
    (f/r/e)*(f/r*e^3) = (e*f/r)^2 := by field_simp

theorem dm_weight {a b f r : ℝ} (hb : b ≠ 0) (hr : r ≠ 0) (ha : a ≠ 0) :
    f/r/(a*b) = f/(a*b*r) := by field_simp

theorem dm_fourth {a b r J L T f : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hr : 0 < r) :
    f/r*(a*b)^3*(J/a)^4*(L/b)^2*(f*T) =
    J^4*L^2*(a*b*r*T)/a^2*(f/r)^2 := by
  field_simp

theorem dm_pole {a b r J L : ℝ} (ha : 0 < a) (hb : 0 < b) (hr : 0 < r) :
    1/r*(a*b)^3*(J/a)^4*(L/b)^4 = J^4*L^4/(a*b*r) := by
  field_simp

theorem dm_cut {b k : ℝ} (hb : 0.30 ≤ b) (hk : 0.28 ≤ k) :
    2*(13/48)-k-b < -0.038 := by linarith

theorem dm_conductor {a b c d : ℝ} (ha : a ≤ 0.002) (hb : b ≤ 13/48)
    (hc : c ≤ 0.002) (hd : 0.30 ≤ d) :
    0.025 < d-a-b-c ∧ 13/24 < 10*(1/16-a) := by constructor <;> linarith

theorem dm_saving {y : ℝ} (hy : 0.025 ≤ y) :
    20*(0.0002:ℝ)+2*y/3 ≤ y-0.004 ∧ -4*(0.0002:ℝ) = -0.0008 := by
  constructor <;> linarith

theorem dm_layer {x y z : ℝ} (hx : 0 < x) (h : (x*y)^2 ≤ x*z) :
    x*y^2 ≤ z := by
  apply le_of_mul_le_mul_left _ hx
  convert h using 1
  ring

theorem dm_full :
    2*(13/24:ℝ) < 2*(2/3:ℝ) ∧ 13/24 < (2/3:ℝ) ∧
    (0.30:ℝ)-0.28 > 0.01 ∧ (13/48:ℝ) < 0.28 := by norm_num

end B33
#print axioms B33.dm_split
#print axioms B33.dm_weight
#print axioms B33.dm_fourth
#print axioms B33.dm_pole
#print axioms B33.dm_cut
#print axioms B33.dm_conductor
#print axioms B33.dm_saving
#print axioms B33.dm_layer
#print axioms B33.dm_full
