import Mathlib

namespace B33

theorem sr_cross {q A B c z u v : ℤ}
    (ha : IsCoprime A q) (h : q ∣ A*c-B*z) (k : q ∣ A*u-B*v) :
    q ∣ c*v-u*z := by
  obtain ⟨a,b,hab⟩ := ha
  obtain ⟨j,hj⟩ := h
  obtain ⟨l,hl⟩ := k
  use a*(j*v-l*z)+b*(c*v-u*z)
  linear_combination -(c*v-u*z)*hab + a*v*hj - a*z*hl

theorem sr_same {q A B c z u v : ℤ}
    (ha : IsCoprime A q) (h : q ∣ A*c-B*z) (k : q ∣ A*u-B*v)
    (h₁ : 0 < c*v) (h₂ : 0 < u*z) (hs : c*v+u*z < q) :
    c*v=u*z := by
  obtain ⟨d,hd⟩ := sr_cross ha h k
  rcases lt_trichotomy d 0 with hl|he|hg
  · nlinarith
  · rw [he, mul_zero] at hd
    omega
  · nlinarith

theorem sr_sign {q A B c z u v : ℤ}
    (ha : IsCoprime A q) (h : q ∣ A*c-B*z) (k : q ∣ A*u+B*v)
    (h₁ : 0 < c*v) (h₂ : 0 < u*z) (hs : c*v+u*z < q) :
    False := by
  have kp : q ∣ A*(-u)-B*v := by
    rw [show A*(-u)-B*v = -(A*u+B*v) by ring]
    exact dvd_neg.mpr k
  obtain ⟨d,hd⟩ := sr_cross ha h kp
  by_cases hd' : d ≤ 0
  · nlinarith
  · nlinarith

theorem sr_divisor {q m r h d : ℤ} (unit : IsCoprime m q)
    (shift : m-r=h*q) (hm : d ∣ m) : d ∣ r ↔ d ∣ h := by
  obtain ⟨a,b,hab⟩ := unit
  constructor
  · intro hr
    have hd := dvd_sub hm hr
    rw [shift] at hd
    rw [show h = a*h*m + b*(h*q) by linear_combination -h*hab]
    exact dvd_add (dvd_mul_of_dvd_right hm _) (dvd_mul_of_dvd_right hd _)
  · intro hh
    rw [show r = m-h*q by omega]
    exact dvd_sub hm (dvd_mul_of_dvd_left hh _)

theorem sr_absolute {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : a=0 ∨ b=0) : |a-b|=a+b := by
  rcases h with h|h
  · simp [h,abs_of_nonneg hb]
  · simp [h,abs_of_nonneg ha]

end B33
#print axioms B33.sr_cross
#print axioms B33.sr_same
#print axioms B33.sr_sign
#print axioms B33.sr_divisor
#print axioms B33.sr_absolute
