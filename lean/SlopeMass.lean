import Mathlib

namespace B33
open Finset

theorem slope_small_divisor {s r d T : ℕ} (hp : r.Prime) (hd : 0 < d)
    (hT : T < r) (hle : d ≤ T) (h : d ∣ s*r) : d ∣ s := by
  have hc : r.Coprime d := hp.coprime_iff_not_dvd.mpr fun hv =>
    (not_le_of_gt (lt_of_le_of_lt hle hT)) (Nat.le_of_dvd hd hv)
  exact hc.symm.dvd_of_dvd_mul_right h

theorem slope_vanish {s r p T : ℕ} (hs : s ≤ T) (hr : T < r) (hp : T < p)
    (pr : r.Prime) (pp : p.Prime) :
    (s*r*p).divisors.filter (fun d => d ≤ T) = s.divisors := by
  ext d
  rw [mem_filter, Nat.mem_divisors, Nat.mem_divisors]
  constructor
  · rintro ⟨⟨h,hne⟩,hle⟩
    have hd : 0 < d := Nat.pos_of_dvd_of_pos h (Nat.pos_of_ne_zero hne)
    exact ⟨slope_small_divisor pr hd hr hle (slope_small_divisor pp hd hp hle h),
      fun e => hne (by simp [e])⟩
  · rintro ⟨h,hne⟩
    exact ⟨⟨dvd_mul_of_dvd_left (dvd_mul_of_dvd_left h _) _, by
      exact mul_ne_zero (mul_ne_zero hne pr.ne_zero) pp.ne_zero⟩,
      le_trans (Nat.le_of_dvd (Nat.pos_of_ne_zero hne) h) hs⟩

theorem slope_mass_cost {ρ : ℝ} (hq : 0.4618 ≤ ρ) :
    3/16 + 3*(1-ρ)/2 + 0.001 ≤ 0.9958 ∧
    3/16 + 2/3 + (0.001 : ℝ) < 0.856 := by constructor <;> linarith

theorem slope_mass_window {x y : ℝ} (hx : 0.0624 ≤ x) (hu : x ≤ 1/16)
    (hs : y ≤ 0.0001) :
    0.06122 < (0.61734-4*x)/6 ∧ (0.61734-4*x)/6 < 0.0614 ∧
    0.06058 < x ∧ x+y < 0.0827 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

#print axioms slope_small_divisor
#print axioms slope_vanish
#print axioms slope_mass_cost
#print axioms slope_mass_window
end B33
