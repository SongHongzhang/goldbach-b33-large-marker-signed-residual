import Mathlib

namespace B33
open Finset

theorem period_gap {r a b : ℕ} (hr : 0 < r) (ha : a ∣ r) (hb : b ∣ r) :
    Nat.lcm (r/a) (r/b) * Nat.gcd a b = r ∧
    a*b ≤ r * Nat.gcd a b := by
  constructor
  · rw [Nat.div_lcm_eq_div_gcd ha hb]
    exact Nat.div_mul_cancel (dvd_trans (Nat.gcd_dvd_left _ _) ha)
  · rw [← Nat.gcd_mul_lcm, mul_comm r]
    exact Nat.mul_le_mul_left _ (Nat.le_of_dvd hr (Nat.lcm_dvd ha hb))

theorem lift_progression {k n w : ℕ} (hw : w ∣ k) (z : ℂ)
    (hz : z^(k/w) = 1) (hz' : z = 1 → k/w ∣ n) :
    ‖∑ i ∈ range (k/w), z^i‖ ≤ (Nat.gcd n k : ℝ) := by
  by_cases h : z = 1
  · have hd : k/w ∣ k := Nat.div_dvd_of_dvd hw
    by_cases hk : k = 0
    · simp [hk]
    have hl := Nat.le_of_dvd (Nat.gcd_pos_of_pos_right n (Nat.pos_of_ne_zero hk))
      (Nat.dvd_gcd (hz' h) hd)
    simpa [h] using (Nat.cast_le (α := ℝ) |>.mpr hl)
  · rw [geom_sum_eq h, hz, sub_self, zero_div, norm_zero]
    positivity

theorem lift_sum {k n : ℕ} (s : Finset ℕ) (hs : s ⊆ k.divisors)
    (u z : ℕ → ℂ) (hu : ∀ w ∈ s, ‖u w‖ ≤ 1)
    (hz : ∀ w ∈ s, z w ^ (k/w) = 1) (hz' : ∀ w ∈ s, z w = 1 → k/w ∣ n) :
    ‖∑ w ∈ s, u w * ∑ i ∈ range (k/w), z w ^ i‖ ≤
      (k.divisors.card : ℝ) * (Nat.gcd n k : ℝ) := by
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ _w ∈ s, (Nat.gcd n k : ℝ) := by
      refine sum_le_sum fun w hw => ?_
      rw [norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hu w hw)).trans
        (lift_progression (Nat.dvd_of_mem_divisors (hs hw)) _ (hz w hw) (hz' w hw))
    _ ≤ _ := by
      rw [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (card_le_card hs)) (by positivity)

end B33

#print axioms B33.period_gap
#print axioms B33.lift_progression
#print axioms B33.lift_sum
