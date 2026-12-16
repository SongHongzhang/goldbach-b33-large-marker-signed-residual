import Mathlib

namespace B33
open Finset

theorem lift_squares {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    ‖∑ i ∈ s, f i‖ ^ 2 ≤ (s.card : ℝ) * ∑ i ∈ s, ‖f i‖ ^ 2 := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le s f) 2).trans
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
    sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) (fun i => ‖f i‖)

theorem lift_cross {u v l m a c : ℕ}
    (hl : u.Coprime l) (hm : v.Coprime m) (huv : u.Coprime v)
    (he : a*l*v = c*m*u) : u ∣ a ∧ v ∣ c := by
  have h : u ∣ a*l*v := he.symm ▸ dvd_mul_left u (c*m)
  have k : v ∣ c*m*u := he ▸ dvd_mul_left v (a*l)
  exact ⟨hl.dvd_of_dvd_mul_right (huv.dvd_of_dvd_mul_right h),
    hm.dvd_of_dvd_mul_right (huv.symm.dvd_of_dvd_mul_right k)⟩

theorem lift_multiple {u m t k r : ℤ} (hc : IsCoprime u r)
    (e : u*m-u*t = k*r) : u ∣ k := by
  obtain ⟨a,b,h⟩ := hc
  use k*a + b*(m-t)
  linear_combination -k*h - b*e

theorem lift_quotient {q a b : ℤ} (he : q ∣ a-b) (hs : |a-b| < q) :
    a = b := by
  by_contra h
  have hn := abs_pos.mpr (sub_ne_zero.mpr h)
  have ha : q ∣ |a-b| := by
    rcases le_total 0 (a-b) with h1|h1
    · rwa [abs_of_nonneg h1]
    · rw [abs_of_nonpos h1]; exact dvd_neg.mpr he
  exact (not_le_of_gt hs) (Int.le_of_dvd hn ha)

theorem lift_ranges {x y n r q : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hn : |n-32| ≤ 0.0001) (hr : |r-96| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) :
    let k := 16.1+x+y-r
    0.099 < k ∧ k < 0.101 ∧ 32.1+n+16.1 < q ∧
      0.05-k+0.001 < -0.048 ∧ (2:ℝ)*16.1 > 32.1 ∧
      2*(x+y)+n-16.1-2*r < -16.09 ∧ x+y+2*(n-16.1)-1.5*r < -32.19 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

theorem lift_prime_ranges {x y n r q : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hn : |n-32| ≤ 0.0001) (hr : |r-96| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) :
    let k := 5.1+x+y-q
    0.099 < k ∧ k < 0.101 ∧ 10.1+n+5.1 < q ∧
      0.05-k+0.001 < -0.048 ∧ (2:ℝ)*5.1 > 10.1 ∧
      2*(x+y)+n-5.1-2*r < -5.09 ∧ x+y+2*(n-5.1)-1.5*r < -10.19 ∧
      2*(5.1+n) < q := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms lift_prime_ranges
#print axioms lift_squares
#print axioms lift_cross
#print axioms lift_multiple
#print axioms lift_quotient
#print axioms lift_ranges

end B33
