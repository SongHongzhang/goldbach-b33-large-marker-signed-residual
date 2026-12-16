import Mathlib

namespace B33

theorem bsqaz_shift {F : Type*} [Field F] (a r d m k : F)
    (hr : r ≠ 0) (hm : m ≠ 0) (hk : k ≠ 0) :
    (a*(m*d)/(r^2*k))/m^2 = (a/(r^2*m))*d/k := by field_simp

theorem bsqaz_local {F : Type*} [Field F] (a c r k : F)
    (hr : r ≠ 0) (hc : c ≠ 0) (hk : k ≠ 0) :
    a/(k*(r*c)^2) = (a/r^2/k)/c^2 := by field_simp

theorem bsqaz_coprime (r m l : ℕ) (h : Squarefree (r*(m*l))) :
    r.Coprime (m*l) := by
  exact Nat.coprime_iff_gcd_eq_one.mpr (Nat.isUnit_iff.mp
    (h (Nat.gcd r (m*l)) (mul_dvd_mul (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _))))

theorem bsqaz_power (s a c : ℚ) :
    (s-48-1.5*a-1.5*c)-(11-a-c)/2 = s-53.5-a-c ∧
    (s-48-1.5*a-1.5*c)+(42.5-s+c)/2 = s/2-26.75-1.5*a-c ∧
    (s-48-1.5*a-1.5*c)+(48-3*(s-c)/4-(s-16)/2)/2 =
      -20+3*s/8-1.5*a-9*c/8 := by
  constructor
  · ring
  constructor <;> ring

theorem bsqaz_margin (s : ℚ) (hl : 47 ≤ s) (hs : s ≤ 53.3) :
    s-11 ≥ 36 ∧ s-16 < 37.4 ∧ s-53.5 ≤ -0.2 ∧
    s/2-26.75 ≤ -0.1 ∧ -20+3*s/8 ≤ -0.0125 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bsqaz_shift
#print axioms B33.bsqaz_local
#print axioms B33.bsqaz_coprime
#print axioms B33.bsqaz_power
#print axioms B33.bsqaz_margin
