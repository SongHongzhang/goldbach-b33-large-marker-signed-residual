import Mathlib

namespace B33

open Finset

theorem parity_choice (s t : ℝ) :
    max (s*t) (-(s*t)) = |s| * |t| := by
  rw [← abs_mul, abs_eq_max_neg]

theorem jump_abs {a b : ℤ} (h : |a-b|=1) :
    1 ≤ |a| ∨ 1 ≤ |b| := by
  have ht := abs_sub a b
  omega

theorem separated_window {a b s t : ℝ} (ha : |t-a| ≤ 1/2)
    (hb : |s-b| ≤ 1/2) (hd : 2 < |a-b|) : 1 < |s-t| := by
  rw [abs_le] at ha hb
  rw [lt_abs] at hd ⊢
  rcases hd with h|h
  · right; linarith
  · left; linarith

theorem final_prime_injective {d e p q : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q)
    (he : 0 < e) (hpe : e < p) (h : d*p=e*q) :
    d=e ∧ p=q := by
  have hpq : p ∣ q := (hp.dvd_mul.mp (h ▸ (dvd_mul_left p d : p ∣ d*p) : p ∣ e*q)).resolve_left
    (Nat.not_dvd_of_pos_of_lt he hpe)
  have heq := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
  subst q
  exact ⟨Nat.eq_of_mul_eq_mul_right hp.pos h, rfl⟩

theorem cost_of_signs {e d : ℝ} :
    d*(2-e)+(1-d)-1-e+d = (2-e)*d-e := by ring

theorem absolute_limit {e d : ℝ} (he : e < 1) (hd : e/(2-e) < d) :
    0 < (2-e)*d-e := by
  rw [div_lt_iff₀ (by linarith : 0 < 2-e)] at hd
  nlinarith

#print axioms parity_choice
#print axioms jump_abs
#print axioms separated_window
#print axioms final_prime_injective
#print axioms cost_of_signs
#print axioms absolute_limit
end B33
