import Mathlib

namespace B33

open Finset

theorem short_divisors {d a M Z : ℕ} (hp : 0 < d) (hm : ∀ k : ℕ, k ∣ M → k ≤ Z → k = 1)
    (hd : d ∣ a*M) (hs : d ≤ Z) : d ∣ a := by
  have h := hm (d.gcd M) (Nat.gcd_dvd_right d M)
  have hg := h ((Nat.le_of_dvd hp (Nat.gcd_dvd_left d M)).trans hs)
  exact (show Nat.Coprime d M from hg).dvd_of_dvd_mul_right hd

theorem strict_scale {x U r M Z : ℝ} (hu : 0 < U)
    (h : r*M ≤ U*Z) (hx : U*x < r*M) :
    x < Z ∧ x < r*M/U ∧ r*M/U ≤ Z := by
  exact ⟨lt_of_mul_lt_mul_left (hx.trans_le h) hu.le,
    (lt_div_iff₀ hu).mpr (by linarith), (div_le_iff₀ hu).mpr (by linarith)⟩

theorem reverse_log_ratio {r U a b : ℝ} (hr : 0 < r) (hu : 0 < U)
    (ha : 0 < a) (hb : 0 < b) :
    Real.log (r*b/U) - Real.log (r*a/U) = Real.log b - Real.log a := by
  rw [Real.log_div (by positivity) hu.ne', Real.log_div (by positivity) hu.ne',
    Real.log_mul hr.ne' hb.ne', Real.log_mul hr.ne' ha.ne']
  ring

theorem shift_log_loss {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a+b+Real.log 2 ≤ (1+2*a)*(b+Real.log 2) := by
  have hl : 0.5 ≤ Real.log 2 := by linarith [Real.log_two_gt_d9]
  nlinarith

theorem band_limit {d e : ℝ} (he : e < 1) :
    d + (1-e)*d-e < 0 ↔ d < e/(2-e) := by
  rw [lt_div_iff₀ (by linarith : 0 < 2-e)]
  constructor <;> intro h <;> nlinarith

#print axioms short_divisors
#print axioms strict_scale
#print axioms reverse_log_ratio
#print axioms shift_log_loss
#print axioms band_limit
end B33
