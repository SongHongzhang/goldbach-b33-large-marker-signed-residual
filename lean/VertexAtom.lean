import Mathlib

namespace B33

theorem vtat_count {ι : Type*} (s : Finset ι) (x : ι → ℝ) (t : ℝ)
    (ht : 0 ≤ t) (hx : ∀ i ∈ s, t ≤ x i) :
    (s.card : ℝ)*t^12 ≤ ∑ i ∈ s, (x i)^12 := by
  simpa using Finset.sum_le_sum (s := s) fun i hi =>
    pow_le_pow_left₀ ht (hx i hi) 12

theorem vtat_pin (p q a b : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hb : 0 < b) (hpb : b < p) (he : p*a = q*b) : p = q := by
  have h : p ∣ q*b := ⟨a, he.symm⟩
  rcases hp.dvd_mul.mp h with h'|h'
  · exact (Nat.prime_dvd_prime_iff_eq hp hq).mp h'
  · exact False.elim ((not_le.mpr hpb) (Nat.le_of_dvd hb h'))

theorem vtat_lift (a b q : ℤ) (h : q ∣ a-b) (hq : |a-b| < q) : a = b := by
  by_contra hn
  have hh : q ∣ |a-b| := by
    rcases le_total 0 (a-b) with h'|h'
    · rwa [abs_of_nonneg h']
    · rwa [abs_of_nonpos h', dvd_neg]
  exact (not_le.mpr hq) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hn)) hh)

theorem vtat_sizes :
    (6*16.309 : ℚ) > 85.0001 ∧ (11*16.309 : ℚ) > 2*85.0001 ∧
    (16*16.309 : ℚ) > 3*85.0001 ∧ (21*16.309 : ℚ) > 4*85.0001 ∧
    (41.7+16.3105 : ℚ) < 84.9999 := by norm_num

theorem vtat_first :
    (16.3105-84.9999+11*3.94 : ℚ) < -25.34 ∧
    (2*(16.3105-84.9999)+22*4.08 : ℚ) < -47.61 ∧
    (3*(16.3105-84.9999)+32*4.55 : ℚ) < -60.46 ∧
    (4*(16.3105-84.9999)+42*4.90 : ℚ) < -68.95 := by norm_num

theorem vtat_last :
    (16.3105-84.9999+12*4.90 : ℚ) < -9.88 ∧
    (2*(16.3105-84.9999)+22*4.90 : ℚ) < -2*9.88 ∧
    (41.7-47.61-2*9.88 : ℚ) < -25.66 ∧
    (41.7-60.46-9.88 : ℚ) < -25.66 ∧
    (41.7-68.95 : ℚ) < -25.66 := by norm_num

end B33

#print axioms B33.vtat_count
#print axioms B33.vtat_pin
#print axioms B33.vtat_lift
#print axioms B33.vtat_sizes
#print axioms B33.vtat_first
#print axioms B33.vtat_last
