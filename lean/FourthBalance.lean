import Mathlib

namespace B33

theorem fb_layer {z p w B C : ℝ} (hp : 0 < p) (hw : 0 < w)
    (hB : 0 ≤ B) (hl : z * p ≤ w * p + B * w) (hm : z * w ≤ C * p) :
    z ≤ w ∨ (z-w)^2 ≤ B*C := by
  rcases le_total z w with h | h
  · exact Or.inl h
  right
  have h1 : (z-w)*p ≤ B*w := by linarith
  have h2 : (z-w)*w ≤ C*p := by nlinarith
  have h3 := mul_le_mul h1 h2 (mul_nonneg (sub_nonneg.mpr h) hw.le) (mul_nonneg hB hw.le)
  apply le_of_mul_le_mul_right _ (mul_pos hp hw)
  nlinarith

theorem fb_range {r h d y : ℝ} (hr : 2/7 ≤ r) (hr' : r ≤ 23/64)
    (hh : h = (5*r+2)/12) (hd : d = r-h) (hy : y = 1-r/2) :
    0 ≤ d ∧ d ≤ 11/256 ∧ 2/7 ≤ h ∧ h ≤ 81/256 ∧
    d ≤ 13/48 - (1-h)/3 ∧ d ≤ h ∧ y ≤ 6/7 ∧ 1-d > y ∧
    1/3-d-1/16 > 1/5 ∧ (1+h)/2-d > 2*y/3 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem fb_normalize {a b X L Y : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hx : 0 < X) (hl : 0 < L) :
    (X*L/(a*b))^2 * (Y/(L/b)^2) = (X/a)^2 * Y := by
  field_simp

theorem fb_exponents (r : ℝ) (h d y : ℝ)
    (hh : h = (5*r+2)/12) (hd : d = r-h) (hy : y = 1-r/2) :
    1-h+y/3-1 = -d ∧ (1-h)/2+3*y/4-1 = -d ∧
    7*y/6-1 = -d ∧ (1-h)/5+y-1 = -d := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem fb_costs {U Y V Z S : ℝ} (hu : 0 < U) (hs : 0 < S) :
    U^2 * Y * (V/U + Z/U^2 + Y/(U*S)) = U*Y*V + Y*Z + U*Y^2/S := by
  field_simp

theorem fb_examples :
    (5*(1/3)+2)/12 = (11:ℝ)/36 ∧
    (5*(3/10)+2)/12 = (7:ℝ)/24 ∧
    (5*(23/64)+2)/12 = (81:ℝ)/256 := by norm_num

end B33
#print axioms B33.fb_layer
#print axioms B33.fb_range
#print axioms B33.fb_normalize
#print axioms B33.fb_exponents
#print axioms B33.fb_costs
#print axioms B33.fb_examples
