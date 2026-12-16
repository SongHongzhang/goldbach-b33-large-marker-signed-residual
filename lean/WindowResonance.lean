import Mathlib

namespace B33

theorem bcmp_unit (a b : ℂ) (ha : a = -1) (hb : b = -1) : a*b = 1 := by
  rw [ha,hb]; ring

theorem bcmp_spacing (j d f a b k l : ℤ) :
    (a*j+k*d)*f - (b*j+l*f)*d =
      j*(a*f-b*d) + (k-l)*d*f := by ring

theorem bcmp_single (p q m : ℕ) (hp : p.Prime) (hd : p ≠ q)
    (hq : q.Prime) (h₁ : p ∣ m) (h₂ : q ∣ m) (h : m < p*q) : m = 0 := by
  by_contra hn
  have hc := (Nat.coprime_primes hp hq).mpr hd
  exact (not_le.mpr h) (Nat.le_of_dvd (Nat.pos_of_ne_zero hn)
    (hc.mul_dvd_of_dvd_of_dvd h₁ h₂))

theorem bcmp_grid (q h t j : ℝ) (hq : 0 < q) (hj : 0 < j)
    (he : h*j=q) :
    (q*j)^2*(h*t/q)*t/(q^4*t) = j*t/q^2 := by
  by_cases ht : t = 0
  · simp [ht]
  field_simp
  rw [← he]
  ring

theorem bcmp_keep (a b t : ℝ) (ht : 0 ≤ t) (h : b ≤ a/2) :
    t*a/2 ≤ t*(a-b) := by nlinarith [mul_le_mul_of_nonneg_left h ht]

theorem bcmp_scale :
    (112 - 11 : ℚ)/4 = 25.25 ∧ (22 : ℚ) < 25.25 ∧ (25.25 : ℚ) < 26 ∧
    (11 + 112 : ℚ)/2 - 85 = -23.5 ∧ (112 : ℚ) < 2*85 ∧
    (4 : ℚ)-24/2 < -6 ∧ (-6-24 : ℚ) = -30 ∧
    (112 : ℚ)/2 - 85/2 - 11 = 2.5 := by norm_num

end B33

#print axioms B33.bcmp_unit
#print axioms B33.bcmp_spacing
#print axioms B33.bcmp_single
#print axioms B33.bcmp_grid
#print axioms B33.bcmp_keep
#print axioms B33.bcmp_scale
