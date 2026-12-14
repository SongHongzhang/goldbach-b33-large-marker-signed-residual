import Mathlib

namespace B33

/-- Cancel the whole common factor from a congruence of products.
    The cofactor is divisible by g when q is coprime to g. -/
theorem reduced_product {g r z q b : ℕ} (hg : 0 < g) (hq : Nat.Coprime g q) :
    q*b ≡ g*z [MOD g*r] ↔ ∃! y : ℕ, b = g*y ∧ q*y ≡ z [MOD r] := by
  constructor
  · intro h
    have hd : g ∣ q*b := (h.dvd_iff (dvd_mul_right g r)).mpr (dvd_mul_right g z)
    obtain ⟨y, hy⟩ := hq.dvd_of_dvd_mul_left hd
    refine ⟨y, ⟨hy, ?_⟩, fun j hj => Nat.eq_of_mul_eq_mul_left hg (hj.1.symm.trans hy)⟩
    rw [hy, mul_left_comm q g] at h
    exact Nat.ModEq.mul_left_cancel' hg.ne' h
  · rintro ⟨y, ⟨hy, h⟩, _⟩
    rw [hy, mul_left_comm q g]
    exact h.mul_left' g

/-- In a reduced residue class both factors are units. -/
theorem product_units {q y r z : ℕ} (hz : Nat.Coprime z r) (h : q*y ≡ z [MOD r]) :
    Nat.Coprime q r ∧ Nat.Coprime y r := by
  have hp : Nat.Coprime (q*y) r := by
    rw [Nat.coprime_iff_gcd_eq_one, ← Nat.dvd_one]
    exact Nat.dvd_trans
      (Nat.dvd_gcd ((h.dvd_iff (Nat.gcd_dvd_right _ _)).mp (Nat.gcd_dvd_left _ _))
        (Nat.gcd_dvd_right _ _)) (by rw [show z.gcd r = 1 from hz])
  exact Nat.coprime_mul_iff_left.mp hp

/-- Remove the part of a divisor already supplied by g. -/
theorem reduced_divisor {d g y : ℕ} (hd : 0 < d) :
    d ∣ g*y ↔ d / Nat.gcd d g ∣ y := by
  have h := Nat.gcd_pos_of_pos_left g hd
  have hc := Nat.coprime_div_gcd_div_gcd h
  rw [← hc.dvd_mul_left, iff_comm, ← Nat.mul_dvd_mul_iff_left h,
    Nat.mul_div_cancel' (Nat.gcd_dvd_left d g), ← mul_assoc,
    Nat.mul_div_cancel' (Nat.gcd_dvd_right d g)]

/-- Separate the lengths in the product of two large sieve bounds. -/
theorem sieve_lengths {x y f : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hf : 0 < f) :
    Real.sqrt ((x+f^2)*x*((y+f^2)*y)) / f ≤
      x*y/f + Real.sqrt (x*y)*(Real.sqrt x + Real.sqrt y) + f*Real.sqrt (x*y) := by
  rw [Real.sqrt_mul hx y]
  have aux (a : ℝ) (ha : 0 ≤ a) : Real.sqrt ((a+f^2)*a) ≤ a+f*Real.sqrt a := by
    rw [Real.sqrt_le_iff]
    refine ⟨by positivity, ?_⟩
    rw [add_sq, mul_pow, Real.sq_sqrt ha]
    nlinarith [show 0 ≤ 2 * a * (f * Real.sqrt a) by positivity]
  rw [Real.sqrt_mul (by positivity : 0 ≤ (x+f^2)*x)]
  refine (div_le_div_of_nonneg_right
    (mul_le_mul (aux x hx) (aux y hy) (by positivity) (by positivity)) hf.le).trans ?_
  apply le_of_eq
  field_simp
  linear_combination - f * Real.sqrt y * (Real.sq_sqrt hx) -
    f * Real.sqrt x * (Real.sq_sqrt hy)

end B33

#print axioms B33.reduced_product
#print axioms B33.product_units
#print axioms B33.reduced_divisor
#print axioms B33.sieve_lengths
