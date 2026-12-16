import Mathlib

namespace B33

theorem binvzz_crt (a h k c : ℚ) (hh : h ≠ 0) (hk : k ≠ 0) (hc : c ≠ 0) :
    (a/c^3)/((h/c)*(k/c)) = a/(c*h*k) := by field_simp

theorem binvzz_axes (p z : ℂ) (hp : p ≠ 0) :
    1 - (p*z + p*z - 1)/p = 1-2*z+1/p := by field_simp; ring

theorem binvzz_curve (x y r d t : ℤ) (h : r*x*y-d*(x+y)=t) :
    (r*x-d)*(r*y-d) = d^2 + r*t := by rw [← h]; ring

theorem binvzz_nonzero (r d z R : ℕ) (h : Squarefree R) (hd : 0 < d)
    (hlt : d < R) : d^2 ≠ r*z*R := by
  intro he
  have hv : R ∣ d^2 := he ▸ dvd_mul_left R (r*z)
  have hu : R ∣ d := (h.dvd_pow_iff_dvd (by decide : (2:ℕ) ≠ 0)).mp hv
  exact (not_le.mpr hlt) (Nat.le_of_dvd hd hu)

theorem binvzz_moment (s h k e t r : ℝ)
    (u : s^4 ≤ h^3*k) (v : k^4 ≤ e^3*t*r) :
    s^16 ≤ h^12*e^3*t*r := by
  have a := pow_le_pow_left₀ (by positivity) u 4
  calc
    s^16 = (s^4)^4 := by ring
    _ ≤ (h^3*k)^4 := a
    _ = h^12*k^4 := by ring
    _ ≤ h^12*(e^3*t*r) := mul_le_mul_of_nonneg_left v (by positivity)
    _ = _ := by ring

theorem binvzz_scale (f : ℚ) :
    96 - 2*(45.5+f+34.5) + (1.5*(45.5+f)-48) + (1.5*34.5-48)
      = -40-f/2 ∧
    (80:ℚ)/31 * (16-1/2) = 40 := by constructor <;> ring

end B33

#print axioms B33.binvzz_crt
#print axioms B33.binvzz_axes
#print axioms B33.binvzz_curve
#print axioms B33.binvzz_nonzero
#print axioms B33.binvzz_moment
#print axioms B33.binvzz_scale
