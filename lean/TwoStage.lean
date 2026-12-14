import Mathlib

namespace B33

/-- A lift of the second inverse gives the first quotient, including its
    residue modulo the first short variable. -/
theorem crt_quotient (m z t t' g x y a k b L c : ℤ) (hg : g ≠ 0)
    (h₁ : t*m - z = g*x*a) (h₂ : m = z*L + g*y*c)
    (hi : t'*L = 1 + g*y*b) (hk : t - t' = g*k) :
    let Z := y*b + k*L
    x*a = z*Z + y*t*c ∧ t'*Z = k + y*t*b := by
  dsimp
  constructor
  · apply mul_left_cancel₀ hg
    linear_combination -h₁ + t * h₂ + z * hi + z*L * hk
  · linear_combination k * hi - y*b * hk

/-- The real phase stays small. The other fraction is read modulo y*t. -/
theorem split_fraction (m z h g x y t a : ℝ)
    (hg : g ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0) (ht : t ≠ 0)
    (hm : t*m - z = g*x*a) :
    h*m/(g*x*y) = h*z/(g*x*y*t) + h*a/(y*t) := by
  field_simp
  linear_combination h * hm

/-- The part divisible by w can be tested without either inverse. -/
theorem test_determinant (z w t u v r s h h' Z Z' k k' b b' : ℤ)
    (ha : u*Z = k + w*r*t*b) (hb : v*Z' = k' + w*s*t*b') :
    z*(h*s*Z - h'*r*Z')*(u*v) ≡ z*(h*k*s*v - h'*k'*r*u) [ZMOD w] := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨z*r*s*t*(h'*u*b' - h*v*b), ?_⟩
  linear_combination -z*h*s*v * ha + z*h'*r*u * hb

/-- A rational collision forces a multiple of the reduced denominator. -/
theorem reduced_collision {a b c d : ℕ} (hb : 0 < b) (h : a*d = c*b) :
    b / a.gcd b ∣ d := by
  have hg := Nat.gcd_pos_of_pos_right a hb
  have hc := Nat.coprime_div_gcd_div_gcd hg
  apply hc.symm.dvd_of_dvd_mul_left
  apply Nat.dvd_of_mul_dvd_mul_left hg
  rw [← mul_assoc, Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _),
    Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _), h]
  exact dvd_mul_left _ _

/-- In the first term the g-loss must be summed with weight g^(-2). -/
theorem two_stage_budget {q j t z g : ℝ}
    (hq : q ≤ 438/1000) (hj : j ≤ 1/16)
    (ht : t ≤ 1/16) (hl : 4/1000 ≤ t) (hz : 9999/10000 ≤ z) :
    let h := 2*q + 2*j - g - z + t
    2*q + 2*j - z - t ≤ -29/10000 ∧
    h - (j-g) - (t-g) ≤ g - 614/10000 ∧
    2*h + (t-q)/2 ≤ -60/1000 - 2*g ∧
    2*h - q ≤ -3/10 - 2*g := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.crt_quotient
#print axioms B33.split_fraction
#print axioms B33.test_determinant
#print axioms B33.reduced_collision
#print axioms B33.two_stage_budget
