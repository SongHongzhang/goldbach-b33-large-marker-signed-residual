import Mathlib

namespace B33

theorem bbrvz_average (q D w : ℂ) (hq : q ≠ 0) (hd : D ≠ 0) :
    (q^2/D)*(w*D)/q^2=w := by field_simp

theorem bbrvz_geom (z w D : ℂ) (hz : z ≠ 1) (h : (1-z)*D=1-w) :
    D=(1-w)/(1-z) := by
  rw [eq_div_iff (sub_ne_zero.mpr (Ne.symm hz)), mul_comm]
  exact h

theorem bbrvz_norm (a b c d : ℝ) :
    (a*c+b*d)^2 ≤ (a^2+b^2)*(c^2+d^2) := by
  nlinarith [sq_nonneg (a*d-b*c)]

theorem bbrvz_median (x y z : ℝ) (h : x-y ≤ z) (k : y-x ≤ z) :
    |x-y| ≤ z := by rw [abs_le]; constructor <;> linarith

theorem bbrvz_ranges (s : ℝ) (h : 5599/100 ≤ s) (g : s ≤ 56) :
    let p := 4*s-149
    let m := 129-2*s
    (85+22)/2-p ≤ -(2146/100) ∧ 2146/100 ≥ (4:ℝ)*(536/100) ∧
    3*m+2*p-4*(2*s-107) = 517-6*s ∧ 2*p-85 ≤ 65 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bbrvz_average
#print axioms B33.bbrvz_geom
#print axioms B33.bbrvz_norm
#print axioms B33.bbrvz_median
#print axioms B33.bbrvz_ranges
