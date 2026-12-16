import Mathlib

namespace B33
theorem full_prime_test {r a v : ℕ} (hr : r ≠ 0) (ha : a ≠ 0) (hv : v ≠ 0) :
    r ∣ Nat.lcm a v ↔
    ∀ p : ℕ, a.factorization p < r.factorization p →
      r.factorization p ≤ v.factorization p := by
  rw [← Nat.factorization_le_iff_dvd hr (Nat.lcm_ne_zero ha hv),
    Nat.factorization_lcm ha hv]
  change (∀ p : ℕ, r.factorization p ≤ max (a.factorization p) (v.factorization p)) ↔ _
  constructor
  · intro h p hp
    specialize h p
    omega
  · intro h p
    specialize h p
    omega

theorem density_charge {r a h q : ℕ} (ha : 0 < a) (hq : 0 < q)
    (hha : h ∣ a) (hhq : h ∣ q) (hr : r ∣ Nat.lcm a q) :
    r*h ≤ Nat.gcd r a * q := by
  have he : Nat.lcm r a ∣ Nat.lcm a q :=
    Nat.lcm_dvd hr (Nat.dvd_lcm_left _ _)
  have hd : h ∣ Nat.gcd a q := Nat.dvd_gcd hha hhq
  have ht : Nat.lcm r a * h ∣ a*q := by
    rw [← Nat.gcd_mul_lcm a q, mul_comm]
    exact Nat.mul_dvd_mul hd he
  apply Nat.le_of_mul_le_mul_left _ ha
  calc
    _ = Nat.gcd r a * (Nat.lcm r a * h) := by
      rw [← mul_assoc (Nat.gcd r a), Nat.gcd_mul_lcm]; ring
    _ ≤ Nat.gcd r a * (a*q) := Nat.mul_le_mul_left _ (Nat.le_of_dvd (Nat.mul_pos ha hq) ht)
    _ = _ := by ring

theorem upper_gap {x v m p D n : ℕ} (hm0 : 0 < m) (hm : m < n) (hp : n < p*D)
    (h : x*v ∣ m) (hpm : p ∣ m) (hc : Nat.Coprime p (x*v)) (hD : D < x*v) :
    False := by
  have hx := hc.mul_dvd_of_dvd_of_dvd hpm h
  have ht := Nat.le_of_dvd hm0 hx
  exact (hm.trans hp).not_ge ((Nat.mul_le_mul_left p hD.le).trans ht)

theorem lcm_over_factor {a v : ℕ} (ha : a ≠ 0) (hv : v ≠ 0) :
    (1:ℝ) / (Nat.lcm a v : ℝ) = (Nat.gcd a v : ℝ) / (a*v : ℝ) := by
  have hn : (Nat.lcm a v : ℝ) ≠ 0 := by exact_mod_cast Nat.lcm_ne_zero ha hv
  apply (div_eq_div_iff hn (by positivity)).mpr
  rw [one_mul]
  exact_mod_cast (Nat.gcd_mul_lcm a v).symm

theorem transformed_pair (p v w q z u : ℝ) :
    (p-v+w)*(q-z+u) = (p-v)*(q-z) + w*(q-z) + (p-v)*u + w*u := by ring

#print axioms full_prime_test
#print axioms density_charge
#print axioms upper_gap
#print axioms lcm_over_factor
#print axioms transformed_pair
end B33
