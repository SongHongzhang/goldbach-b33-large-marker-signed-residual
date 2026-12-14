import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

/-- Multiplicative support bounds for a convolution power and a last factor. -/
theorem power_support (w f : ArithmeticFunction ℝ) (D : ℕ)
    (hw : ∀ a < D, w a = 0) (i m : ℕ) (hm : m < D^i) :
    (w^i * f) m = 0 := by
  induction i generalizing m with
  | zero =>
    rw [pow_zero] at hm
    have : m = 0 := by omega
    simp [this]
  | succ i ih =>
    rw [pow_succ', mul_assoc, ArithmeticFunction.mul_apply]
    refine sum_eq_zero fun a ha => ?_
    have he := (Nat.mem_divisorsAntidiagonal.mp ha).1
    by_cases hl : a.1 < D
    · rw [hw a.1 hl, zero_mul]
    have hr : a.2 < D^i := by
      by_contra! hc
      apply hm.not_ge
      rw [pow_succ', ← he]
      exact Nat.mul_le_mul (le_of_not_gt hl) hc
    rw [ih a.2 hr, mul_zero]

theorem truncated_inverse (u : ArithmeticFunction ℝ) (D : ℕ)
    (hu : ∀ a < D, u a = μ₀ a) (m : ℕ) (hm : m < D) :
    (1 - u * ζ₀) m = 0 := by
  have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
  rw [sub_apply, sub_eq_zero, ← h, ArithmeticFunction.mul_apply,
    ArithmeticFunction.mul_apply]
  refine sum_congr rfl fun a ha => ?_
  obtain ⟨he, hn⟩ := Nat.mem_divisorsAntidiagonal.mp ha
  have hd : a.1 ∣ m := ⟨a.2, he.symm⟩
  rw [hu _ (lt_of_le_of_lt (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd) hm)]

theorem eightfold_marker (u : ArithmeticFunction ℝ) (D m : ℕ)
    (hu : ∀ a < D, u a = μ₀ a) (hm : m < D^8) :
    Λ m =
      ((8*u - 28*u^2*ζ₀ + 56*u^3*ζ₀^2 - 70*u^4*ζ₀^3 +
        56*u^5*ζ₀^4 - 28*u^6*ζ₀^5 + 8*u^7*ζ₀^6 - u^8*ζ₀^7) * log : ArithmeticFunction ℝ) m := by
  have hs := power_support _ Λ D (truncated_inverse u D hu) 8 m hm
  have h : Λ - (1-u*ζ₀)^8 * Λ =
      (8*u - 28*u^2*ζ₀ + 56*u^3*ζ₀^2 - 70*u^4*ζ₀^3 +
        56*u^5*ζ₀^4 - 28*u^6*ζ₀^5 + 8*u^7*ζ₀^6 - u^8*ζ₀^7) * log := by
    rw [← zeta_mul_vonMangoldt]
    ring
  rw [← h, sub_apply, hs, sub_zero]

theorem tiny_product_budget {r y : ℝ}
    (hr : r ≤ 17) (hy : y ≤ r/2000) : y < 1/12 := by
  linarith

/-- Coefficients when the distinguished logarithm is long or short. -/
theorem signed_coefficients :
    ∀ r : Fin 8, (∑ i ∈ Finset.range 8,
      (-1 : ℤ)^i * Nat.choose 8 (i+1) * Nat.choose i r.val) = (-1 : ℤ)^r.val := by
  decide

theorem long_count {x y : ℝ} (hp : 58/100 < x+y) (hy : y < 1/2000) :
    501/1000 < x := by
  linarith

end
end B33

#print axioms B33.power_support
#print axioms B33.truncated_inverse
#print axioms B33.eightfold_marker
#print axioms B33.tiny_product_budget
#print axioms B33.signed_coefficients
#print axioms B33.long_count
