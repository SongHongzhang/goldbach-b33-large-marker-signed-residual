import Mathlib

namespace B33

theorem residue_dvd {k a b c : ℕ} (ha : a ∣ k) (hb : b ∣ k) (hc : c ∣ k) :
    a*b*c ∣ k^3 := by
  rw [show k^3 = k*k*k by ring]
  exact mul_dvd_mul (mul_dvd_mul ha hb) hc

theorem residue_scale {k E F : ℕ} (hk : 0 < k) (h : k ∣ E)
    (hf : E*F ∣ k^3) :
    0 < k^3/(E*F) ∧ k^3/(E*F) ≤ k^2 := by
  have hp := Nat.pos_of_dvd_of_pos hf (pow_pos hk 3)
  have he : k ≤ E*F := Nat.le_of_dvd hp (dvd_mul_of_dvd_left h F)
  constructor
  · exact Nat.div_pos (Nat.le_of_dvd (pow_pos hk 3) hf) hp
  apply le_of_mul_le_mul_right _ hp
  rw [Nat.div_mul_cancel hf, pow_succ]
  exact Nat.mul_le_mul_left _ he

theorem residue_fraction {K : Type*} [Field K] (n h c k E F : K)
    (hh : h ≠ 0) (hc : c ≠ 0) (hk : k ≠ 0) (he : E ≠ 0) (hf : F ≠ 0) :
    n/(h*c)/k^3*E*F = n/(h*c*(k^3/(E*F))) := by
  field_simp

theorem residue_weight {x k r E F A : ℝ} (hk : 0 < k) (hr : 0 < r)
    (he : 0 < E) (hf : 0 < F) (ha : 0 < A) :
    x/(k*r) * (E / ((k*r)*k^2)) =
      x*A/(A*(k^3/(E*F))*F*k*r^2) := by
  field_simp

theorem residue_support {x k r E F A : ℝ} (hk : 0 < k) (hr : 0 < r)
    (he : 0 < E) (hf : 0 < F) (ha : 0 < A) (hx : 0 < x) :
    (k*r)^3/(x*E*F) = r^3*(A*(k^3/(E*F)))/(x*A) := by
  field_simp

theorem residue_range {a d e z : ℝ} (he : 0 < e) (ha : a ≤ 28*e + 3*z)
    (hz : 4*z < e) (hd : d ≤ 100*e) :
    a < 29*e ∧ a+2*d < 229*e := by
  constructor <;> linarith

#print axioms residue_dvd
#print axioms residue_scale
#print axioms residue_fraction
#print axioms residue_weight
#print axioms residue_support
#print axioms residue_range
end B33
