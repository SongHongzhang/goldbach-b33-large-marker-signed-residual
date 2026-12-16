import Mathlib

namespace B33

theorem three_bad_events (p : ℝ) (hp : 0 < p) :
    1 - (1 / p + 1 / p - 1 / p^2 + (p-1) / p^2) =
    (1 - 1 / p) * (1 - 2 / p) := by
  field_simp
  ring

theorem smaller_box {n x u v : ℕ} (h : x*u*v ≤ n) :
    (x * min u v)^2 ≤ n*x := by
  have hs : min u v * min u v ≤ u*v := Nat.mul_le_mul (min_le_left _ _) (min_le_right _ _)
  calc
    _ = x * (min u v * min u v) * x := by ring
    _ ≤ x*(u*v)*x := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
    _ ≤ n*x := by rw [← mul_assoc]; exact Nat.mul_le_mul_right _ h

theorem exponent_reserve {k s : ℝ} (hk : k < 1/7) (hs : s ≤ (1+k)/2) :
    k + 3*s/2 < 1 ∧ k + 3*0.5382/2 < 1 ∧ 1-1/16+0.01 < (1 : ℝ) := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sparse_log_saving {a : ℝ} (ha : a < 0.015) :
    2-3+a+(1-0.015) < 0 ∧ 2-3+2*a < 0 := by
  constructor <;> linarith

theorem rough_gcd {X u v q y n : ℕ} (h : X*(u*v) + q*y = n)
    (hc : Nat.Coprime (u*v) (Nat.gcd n y)) :
    Nat.gcd X y = Nat.gcd n y := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_right _ _)
    rw [← h]
    exact dvd_add (dvd_mul_of_dvd_left (Nat.gcd_dvd_left _ _) _)
      (dvd_mul_of_dvd_right (Nat.gcd_dvd_right _ _) _)
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_right _ _)
    apply hc.symm.dvd_of_dvd_mul_right
    have ht : Nat.gcd n y ∣ X*(u*v)+q*y := by rw [h]; exact Nat.gcd_dvd_left _ _
    exact (Nat.dvd_add_iff_left (dvd_mul_of_dvd_right (Nat.gcd_dvd_right n y) q)).mpr ht

#print axioms three_bad_events
#print axioms smaller_box
#print axioms exponent_reserve
#print axioms sparse_log_saving
#print axioms rough_gcd
end B33
