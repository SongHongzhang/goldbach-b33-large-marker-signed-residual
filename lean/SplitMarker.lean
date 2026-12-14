import Mathlib

namespace B33
open ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

/-- Use any two initial pieces, with no cutoff convention built in. -/
theorem vaughan_split (u v : ArithmeticFunction ℝ) :
    Λ = v + u * log - (u * v) * ζ₀ + (μ₀ - u) * ((Λ - v) * ζ₀) := by
  have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
  have h₁ : μ₀ * ((Λ - v) * ζ₀) = Λ - v := by
    rw [mul_comm (Λ - v), ← mul_assoc, h, one_mul]
  rw [sub_mul, h₁, sub_mul Λ, mul_comm Λ ζ₀, zeta_mul_vonMangoldt]
  ring

/-- The leftover part of the common divisor must divide the second factor. -/
theorem allocate_gcd {a b g : ℕ} (hg : 0 < g) (hd : g ∣ a*b) :
    let f := g.gcd a
    g / f ∣ b ∧ Nat.Coprime (g / f) (a / f) := by
  have hp := Nat.gcd_pos_of_pos_left a hg
  have hc := Nat.coprime_div_gcd_div_gcd hp
  refine ⟨hc.dvd_of_dvd_mul_left ?_, hc⟩
  apply Nat.dvd_of_mul_dvd_mul_left hp
  rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _), ← mul_assoc,
    Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)]
  exact hd

theorem free_budget {p d j f : ℝ}
    (hp : p ≤ 58/100) (hd : d ≤ 5/1000) (hj : j ≤ 1/16)
    (hf : f ≤ 2*(25/1000)) :
    3/2*(p+d) + j + f - 1 ≤ -1/100 := by
  linarith

theorem split_budget {p d j q u v : ℝ}
    (hp : p ≤ 58/100) (hd : d ≤ 5/1000) (hj : j ≤ 1/16)
    (hq : q ≤ 438/1000)
    (huv : q = u + v) (hv : 25/1000 ≤ v) (hvu : v ≤ u) :
    let h := p+q+d+j-1
    p+u-1 ≤ -7/1000 ∧ 2*h-u ≤ -48/1000 ∧
    2*h + u/2 + v + j - p ≤ -18/1000 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end
end B33

#print axioms B33.vaughan_split
#print axioms B33.allocate_gcd
#print axioms B33.free_budget
#print axioms B33.split_budget
