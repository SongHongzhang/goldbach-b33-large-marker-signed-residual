import Mathlib

namespace B33

open ArithmeticFunction
local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

theorem wd_inverse (f : ArithmeticFunction ℝ) :
    μ₀ = f+f-f*f*ζ₀ + (1-f*ζ₀)*(μ₀-f) := by
  have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
  linear_combination f*h

theorem wd_trunc (f : ArithmeticFunction ℝ) (z d : ℕ)
    (hf : ∀ a ≤ z, f a = μ₀ a) (hd : f d = 0) (hu : d < (z+1)^2) :
    μ₀ d = -((f*f*ζ₀) d) := by
  have ha : ∀ a ≤ z, (1-f*ζ₀) a = 0 := by
    intro a had
    have h : μ₀ * ζ₀ = 1 := by rw [mul_comm, coe_zeta_mul_coe_moebius]
    rw [sub_apply, sub_eq_zero, ← h, ArithmeticFunction.mul_apply,
      ArithmeticFunction.mul_apply]
    refine Finset.sum_congr rfl fun b hb => ?_
    obtain ⟨he, hn⟩ := Nat.mem_divisorsAntidiagonal.mp hb
    have hle : b.1 ≤ a := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) ⟨b.2, he.symm⟩
    rw [hf _ (hle.trans had)]
  have hz : ((1-f*ζ₀)*(μ₀-f)) d = 0 := by
    rw [ArithmeticFunction.mul_apply]
    refine Finset.sum_eq_zero fun a h => ?_
    have e := (Nat.mem_divisorsAntidiagonal.mp h).1
    by_cases h1 : a.1 ≤ z
    · rw [ha _ h1, zero_mul]
    have h2 : a.2 ≤ z := by
      by_contra! h2
      apply hu.not_ge
      rw [pow_two, ← e]
      exact Nat.mul_le_mul (by omega) (by omega)
    rw [sub_apply, sub_apply, hf _ h2, sub_self, mul_zero]
  have e := DFunLike.congr_fun (wd_inverse f) d
  rw [add_apply, hz, sub_apply, add_apply, hd] at e
  simpa using e

theorem wd_window {h t : ℝ} (hh : h ≤ 0.2105) (ht : 0.24995 ≤ t) :
    0.03938 ≤ t-0.00001-(h+0.00006) := by linarith

theorem wd_step {x y L U : ℝ} (h : 0.03938 ≤ U-L) (hs : y-x ≤ 0.0392)
    (hx : x < L) (hy : y < L ∨ U < y) : y < L := by
  rcases hy with hy|hy <;> linarith

theorem wd_jump {x s a L U : ℝ} (hl : x+s < L) (hu : U < x+a) :
    U-L+s < a := by linarith

theorem wd_volume {x y s w : ℝ} (hw : 0.03938 ≤ w) (hx : w+s < x)
    (hy : w+s < y) (hu : x+y+s ≤ 0.125) :
    3*s < 0.04624 ∧ s < 0.015414 ∧ s < 1/32 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem wd_guard {x y h t : ℝ} (h1 : x < h+0.00005 ∨ t < x)
    (h2 : |y-x| ≤ 4*0.0000001) :
    y < h+0.00006 ∨ t-0.00001 < y := by
  rw [abs_le] at h2
  rcases h1 with h1|h1
  · left
    linarith
  · right
    linarith

theorem wd_short {a b d i j t s : ℝ}
    (hs : a+b < d+0.00005)
    (ha : t-0.00001-(d+i+j+0.00006)+s < a)
    (hb : t-0.00001-(d+i+j+0.00006)+s < b) (ht : 0.24995 ≤ t)
    (hd : d ≤ 0.0855) (hi : i+j ≤ 0.125) : s < 0.003395 := by linarith

end B33

#print axioms B33.wd_inverse
#print axioms B33.wd_trunc
#print axioms B33.wd_window
#print axioms B33.wd_step
#print axioms B33.wd_jump
#print axioms B33.wd_volume
#print axioms B33.wd_guard
#print axioms B33.wd_short
