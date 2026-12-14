import Mathlib

namespace B33
open ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

/-- The two short divisor sums collapse independently, including prime powers. -/
theorem short_collapse (d y : ℕ) :
    (μ₀ * ζ₀) d * (μ₀^3 * ζ₀^3) y =
    if d = 1 ∧ y = 1 then 1 else 0 := by
  have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
  rw [← mul_pow, h, one_pow]
  by_cases hd : d = 1 <;> simp [ArithmeticFunction.one_apply, hd]

theorem prefix_length {a b : ℝ} (ha : a < 1/2000)
    (hb : b ≤ 1124/10000) : a+b < 113/1000 := by
  linarith

theorem boundary_pair {k x t : ℝ}
    (ht : t < 1/2000) (h : 559/1000 < k+x+t)
    (h' : k+x ≤ 559/1000) :
    5585/10000 < k+x ∧ k+x ≤ 559/1000 := by
  constructor <;> linarith

/-- Recover all one-variable cutoffs after replacing both short products. -/
theorem core_lengths {k a b c d y : ℝ}
    (hd : 0 ≤ d) (hy : 0 ≤ y) (hp : 617/1000 < a+b+c+y)
    (hs : k+a+b+c+d+y ≤ 1)
    (ha : 559/1000 < k+a) (hb : 559/1000 < k+b) (hc : 559/1000 < k+c) :
    3385/10000 < k ∧ k+d < 383/1000 ∧ 176/1000 < a ∧
    a+y < 265/1000 ∧ a+b < 441/1000 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem split_marker_pair {k a b : ℝ}
    (hk : 3385/10000 < k) (hk' : k < 383/1000)
    (ha : 1124/10000 < a) (hb : 1124/10000 < b)
    (hab : a+b < 265/1000) :
    45/100 < k+a ∧ k+a < 536/1000 := by
  constructor <;> linarith

theorem split_quotient_pair {k t a b c : ℝ}
    (hk : 3385/10000 < k) (ht : 1124/10000 < t) (ht' : 3*t ≤ k)
    (ha : 176/1000 < a) (hb : a ≤ b) (hc : b ≤ c)
    (hs : k+a+b+c ≤ 1) :
    464/1000 < t+a+b ∧ t+a+b < 554/1000 := by
  constructor <;> linarith

end
end B33

#print axioms B33.short_collapse
#print axioms B33.prefix_length
#print axioms B33.boundary_pair
#print axioms B33.core_lengths
#print axioms B33.split_marker_pair
#print axioms B33.split_quotient_pair
