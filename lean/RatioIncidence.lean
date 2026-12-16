import Mathlib

namespace B33

open Finset

theorem incidence_product {n m h k d : ℕ} (hn : 0 < n)
    (hd : d = n.gcd m) (hc : n * k = m * h) :
    n / d ∣ h ∧ m / d ∣ k := by
  subst d
  have hg := Nat.gcd_pos_of_pos_left m hn
  have eq : n / n.gcd m * k = m / n.gcd m * h := by
    apply Nat.eq_of_mul_eq_mul_left hg
    rw [← mul_assoc, ← mul_assoc, Nat.mul_div_cancel' (Nat.gcd_dvd_left n m),
      Nat.mul_div_cancel' (Nat.gcd_dvd_right n m), hc]
  have hp := Nat.coprime_div_gcd_div_gcd hg
  exact ⟨hp.dvd_of_dvd_mul_left (by rw [← eq]; exact dvd_mul_right _ _),
    hp.symm.dvd_of_dvd_mul_left (by rw [eq]; exact dvd_mul_right _ _)⟩

theorem incidence_mass {ι : Type*} (s : Finset ι) (f r : ι → ℝ)
    {m : ℝ} (hf : ∀ i ∈ s, 0 ≤ f i) (hm : ∀ i ∈ s, f i ≤ m) :
    (∑ i ∈ s, f i * r i)^2 ≤ (m * ∑ i ∈ s, f i) * ∑ i ∈ s, (r i)^2 := by
  apply (sum_mul_sq_le_sq_mul_sq s f r).trans
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  rw [sq]
  exact mul_le_mul_of_nonneg_right (hm i hi) (hf i hi)

theorem incidence_absorb {x h a b c : ℝ} (hx : 0 < x) (ha : 0 < a)
    (hb : 2*b*h^2 ≤ a) (hc : a*x^2 ≤ h^2*(c*x+b*x^2)) :
    x ≤ 2*h^2*c/a := by
  rw [le_div_iff₀ ha]
  apply le_of_mul_le_mul_right _ hx
  nlinarith [mul_le_mul_of_nonneg_right hb (sq_nonneg x)]

theorem incidence_powers {m n q j d : ℝ}
    (hm : |m-80| ≤ 0.0001) (hn : |n-32| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hj : |j-11| ≤ 0.0001)
    (hd : 0 ≤ d) :
    let l := q+2*j-d
    let h := l-m+0.001
    let c := 2*n+d-l
    2*h-l ≤ -52.99 ∧ 3*h+c+0.02 ≤ 38.03 ∧
    4*h+c-l+0.02 ≤ -41.97 ∧ h+0.01 < 27.02 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms incidence_product
#print axioms incidence_mass
#print axioms incidence_absorb
#print axioms incidence_powers

end B33
