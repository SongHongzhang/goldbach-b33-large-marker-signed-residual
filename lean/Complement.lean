import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

def cut (T : ℕ) (f : ArithmeticFunction ℝ) : ArithmeticFunction ℝ :=
  ⟨fun m => if m ≤ T then f m else 0, by simp⟩

theorem cut_product_zero (B Z m : ℕ) (f g : ArithmeticFunction ℝ) (hm : B * Z < m) :
    (cut B f * cut Z g) m = 0 := by
  rw [ArithmeticFunction.mul_apply]
  refine sum_eq_zero fun x hx => ?_
  have hx' := (Nat.mem_divisorsAntidiagonal.mp hx).1
  change (if x.1 ≤ B then f x.1 else 0) * (if x.2 ≤ Z then g x.2 else 0) = 0
  split_ifs with h k
  · exact False.elim (hm.not_ge (hx' ▸ Nat.mul_le_mul h k))
  all_goals simp

/-- The convolution error has no terms up to and including B. -/
theorem initial_match (B m : ℕ) (w : ArithmeticFunction ℝ) (hm : m ≤ B) :
    (cut B (w * ζ₀) * μ₀ - w) m = 0 := by
  rw [sub_apply, sub_eq_zero]
  calc
    _ = (w * ζ₀ * μ₀ : ArithmeticFunction ℝ) m := by
      rw [ArithmeticFunction.mul_apply, ArithmeticFunction.mul_apply]
      refine sum_congr rfl fun x hx => ?_
      obtain ⟨hx', hn⟩ := Nat.mem_divisorsAntidiagonal.mp hx
      have hd : x.1 ∣ m := ⟨x.2, hx'.symm⟩
      have h := (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd).trans hm
      exact congrArg (fun y : ℝ => y * μ₀ x.2)
        (ite_eq_left h : (if x.1 ≤ B then (w * ζ₀) x.1 else 0) = _)
    _ = _ := by rw [mul_assoc, coe_zeta_mul_coe_moebius, mul_one]

/-- Complementing once more makes the averaging variable longer than B. -/
theorem tail_coefficient (B : ℕ) (w : ArithmeticFunction ℝ) :
    cut B (w * ζ₀) * μ₀ - w = -((w * ζ₀ - cut B (w * ζ₀)) * μ₀) := by
  rw [sub_mul, mul_assoc w, coe_zeta_mul_coe_moebius, mul_one, neg_sub]

/-- Both cuts are on the original variables. The product of the two short
    pieces is retained, so there is no endpoint or prime-power error. -/
theorem marker_complement (B Z : ℕ) (w : ArithmeticFunction ℝ) :
    (w * ζ₀ - cut B (w * ζ₀)) * (Λ - cut Z Λ) =
      -((w * cut Z Λ) * ζ₀) - (cut B (w * ζ₀) * μ₀ - w) * log +
      cut B (w * ζ₀) * cut Z Λ := by
  have h : (w * ζ₀) * Λ = w * log := by rw [mul_assoc, zeta_mul_vonMangoldt]
  rw [sub_mul, mul_sub, h, mul_sub, sub_mul, mul_assoc (cut B (w * ζ₀)) _ log,
    moebius_mul_log_eq_vonMangoldt]
  ring

theorem reduced_complement (B Z m : ℕ) (w : ArithmeticFunction ℝ)
    (hm : B * Z < m) :
    ((w * ζ₀ - cut B (w * ζ₀)) * (Λ - cut Z Λ)) m =
      -((w * cut Z Λ) * ζ₀) m - ((cut B (w * ζ₀) * μ₀ - w) * log) m := by
  rw [marker_complement, add_apply, cut_product_zero B Z m _ _ hm, add_zero,
    sub_apply, neg_apply]

/-- Feasible lengths for the two different applications of the
    asymmetric estimate. -/
theorem two_boxes :
    (27 : ℝ) * 0.515 < 14 ∧ (33 : ℝ) * 0.515 < 17 ∧
    (16 : ℝ) * (67/128) + 11 * 0.5095 < 14 ∧
    (13 : ℝ) * (67/128) + 20 * 0.5095 < 17 := by
  norm_num

end
end B33

#print axioms B33.cut_product_zero
#print axioms B33.initial_match
#print axioms B33.marker_complement
#print axioms B33.reduced_complement
#print axioms B33.two_boxes
#print axioms B33.tail_coefficient
