import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

/-- Multiplicative support bounds for a convolution power and a last factor. -/
theorem cut_support (w f : ArithmeticFunction ℝ) (D : ℕ)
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

theorem cut_inverse (u : ArithmeticFunction ℝ) (D : ℕ)
    (hu : ∀ a < D, u a = μ₀ a) (m : ℕ) (hm : m < D) :
    (1 - u * ζ₀) m = 0 := by
  have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
  rw [sub_apply, sub_eq_zero, ← h, ArithmeticFunction.mul_apply,
    ArithmeticFunction.mul_apply]
  refine sum_congr rfl fun a ha => ?_
  obtain ⟨he, hn⟩ := Nat.mem_divisorsAntidiagonal.mp ha
  have hd : a.1 ∣ m := ⟨a.2, he.symm⟩
  rw [hu _ (lt_of_le_of_lt (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd) hm)]

theorem fifteenfold_marker (u : ArithmeticFunction ℝ) (D m : ℕ)
    (hu : ∀ a < D, u a = μ₀ a) (hm : m < D^15) :
    Λ m =
      ((15*u - 105*u^2*ζ₀ + 455*u^3*ζ₀^2 - 1365*u^4*ζ₀^3 +
        3003*u^5*ζ₀^4 - 5005*u^6*ζ₀^5 + 6435*u^7*ζ₀^6 - 6435*u^8*ζ₀^7 +
        5005*u^9*ζ₀^8 - 3003*u^10*ζ₀^9 + 1365*u^11*ζ₀^10 - 455*u^12*ζ₀^11 +
        105*u^13*ζ₀^12 - 15*u^14*ζ₀^13 + u^15*ζ₀^14) * log : ArithmeticFunction ℝ) m := by
  have hs := cut_support _ Λ D (cut_inverse u D hu) 15 m hm
  have h : Λ - (1-u*ζ₀)^15 * Λ =
      (15*u - 105*u^2*ζ₀ + 455*u^3*ζ₀^2 - 1365*u^4*ζ₀^3 +
        3003*u^5*ζ₀^4 - 5005*u^6*ζ₀^5 + 6435*u^7*ζ₀^6 - 6435*u^8*ζ₀^7 +
        5005*u^9*ζ₀^8 - 3003*u^10*ζ₀^9 + 1365*u^11*ζ₀^10 - 455*u^12*ζ₀^11 +
        105*u^13*ζ₀^12 - 15*u^14*ζ₀^13 + u^15*ζ₀^14) * log := by
    rw [← zeta_mul_vonMangoldt]
    ring
  rw [← h, sub_apply, hs, sub_zero]

def shortCoeff (k i : ℕ) : ℤ :=
  (-1 : ℤ)^i * Nat.choose 15 (i+1) * Nat.choose i k

set_option maxRecDepth 8000 in
set_option maxHeartbeats 2000000 in
theorem cut_moments :
    ∀ k : Fin 13,
    (∑ i ∈ range 15, shortCoeff k.val i) = (-1 : ℤ)^k.val ∧
    (∑ i ∈ range 15, shortCoeff k.val i * (i+1 : ℕ)) = 0 := by
  decide +kernel

theorem cut_affine (f x : ArithmeticFunction ℝ) (m D : ℕ)
    (hx : ∀ a < D, (1-x) a = 0) (hm : m < D^2) (i : ℕ) :
    (x^i*f) m = f m - i * ((1-x)*f) m := by
  induction i with
  | zero => simp
  | succ i ih =>
    have he : ((1-x)*(x^i*f)) m = ((1-x)*f) m := by
      clear ih
      induction i with
      | zero => simp
      | succ j hj =>
        have h := cut_support (1-x) (x^j*f) D hx 2 m hm
        have hid : (1-x)*(x^(j+1)*f) = (1-x)*(x^j*f) - (1-x)^2*(x^j*f) := by ring
        rw [hid, sub_apply, h, sub_zero, hj]
    have hid : x^(i+1)*f = x^i*f - (1-x)*(x^i*f) := by ring
    rw [hid, sub_apply, he, ih, Nat.cast_succ]
    ring

theorem cut_restore (f u : ArithmeticFunction ℝ) (D m : ℕ)
    (hu : ∀ a < D, u a = μ₀ a) (hm : m < D^2) (k : Fin 13) :
    (∑ i ∈ range 15, (shortCoeff k.val i : ℝ)*((u*ζ₀)^(i+1)*f) m)
    = (-1 : ℝ)^k.val * f m := by
  obtain ⟨h1,h2⟩ := cut_moments k
  have h1' := congrArg (Int.cast : ℤ → ℝ) h1
  have h2' := congrArg (Int.cast : ℤ → ℝ) h2
  push_cast at h1' h2'
  simp_rw [cut_affine f (u*ζ₀) m D (cut_inverse u D hu) hm, Nat.cast_succ,
    mul_sub, ← mul_assoc]
  rw [sum_sub_distrib, ← sum_mul, ← sum_mul, h1', h2', zero_mul, sub_zero]

theorem cut_budget {r l : ℝ} (hr : 0.0468*r ≤ 0.5708)
    (hl : l < 0.0781) :
    r < 13 ∧ l+0.0468 < 0.12495 ∧ l < 2*0.0468 ∧ (0.5708 : ℝ) < 15*0.0468 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end

end B33

#print axioms B33.cut_support
#print axioms B33.cut_inverse
#print axioms B33.fifteenfold_marker
#print axioms B33.cut_moments
#print axioms B33.cut_affine
#print axioms B33.cut_restore
#print axioms B33.cut_budget
