import Mathlib

namespace B33

theorem truncated_pair {r e V U : ℕ} (hr : r ≤ U) (hV : V*V ≤ U)
    (he : e ≤ V) (hmin : e = 1 ∨ r ≤ e) (hcross : V < r*e) :
    V < r*e ∧ r*e ≤ U := by
  refine ⟨hcross, ?_⟩
  rcases hmin with h | h
  · simpa [h] using hr
  · exact (Nat.mul_le_mul (h.trans he) he).trans hV

theorem remove_modulus {n v p a q : ℕ} (h : p*a + q*v = n)
    (hc : Nat.Coprime (Nat.gcd n v) (p*a)) : Nat.gcd n v = 1 := by
  have ht : Nat.gcd n v ∣ p*a+q*v := by rw [h]; exact Nat.gcd_dvd_left _ _
  have hd := (Nat.dvd_add_iff_left (dvd_mul_of_dvd_right (Nat.gcd_dvd_right n v) q)).mpr ht
  exact Nat.dvd_one.mp (by rw [← hc.gcd_eq_one]; exact Nat.dvd_gcd (dvd_refl _) hd)

theorem unique_quotient {p a q n v w : ℕ} (ha : 0 < a) (hv : 0 < v)
    (h : p*a + q*v = n) (hw : p*a + w*v = n) :
    q = w ∧ p ≤ n := by
  refine ⟨Nat.eq_of_mul_eq_mul_right hv (Nat.add_left_cancel (h.trans hw.symm)), ?_⟩
  exact (Nat.le_mul_of_pos_right p ha).trans (by omega)

theorem three_sieve_budget {r : ℝ} (hr : 7/16 ≤ r) (ht : r ≤ 0.507) :
    0.014 < (0.015 : ℝ) ∧ 2*0.015 < (1/16 : ℝ) ∧
    0.42 < 1-r ∧ 3*(1-r)/2 ≤ 27/32 ∧ 1-r ≤ 2/3 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem all_rows {b d e : ℝ} :
    2 - 3 - e + b + d = b + d - 1 - e ∧
    (2 - 3 - e + 1 + d < 0 ↔ d < e) ∧
    (2 - 3 - e + d + d < 0 ↔ d < (1+e)/2) := by
  refine ⟨by ring, ⟨?_,?_⟩, ⟨?_,?_⟩⟩ <;> intro h <;> linarith

#print axioms truncated_pair
#print axioms remove_modulus
#print axioms unique_quotient
#print axioms three_sieve_budget
#print axioms all_rows
end B33
