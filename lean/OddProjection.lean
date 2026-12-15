import Mathlib

namespace B33
open Finset DirichletCharacter
open scoped ComplexConjugate

variable {q : ℕ} [NeZero q]

theorem unit_char_sum (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, conj (χ x) * χ y) =
      if x = y then (q.totient : ℂ) else 0 := by
  have h (χ : DirichletCharacter ℂ q) : conj (χ x) = χ (x : ZMod q)⁻¹ := by
    change star (χ x) = _
    rw [MulChar.star_apply', MulChar.inv_apply, Ring.inverse_unit, ZMod.inv_coe_unit]
  simp_rw [h]
  rw [sum_char_inv_mul_char_eq ℂ x.isUnit]
  simp [Units.ext_iff]

theorem odd_kernel (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, (1 - χ (-1)) * (conj (χ x) * χ y)) =
      (if x = y then (q.totient : ℂ) else 0) -
      (if x = -y then (q.totient : ℂ) else 0) := by
  rw [← unit_char_sum x y, ← unit_char_sum x (-y), ← sum_sub_distrib]
  refine sum_congr rfl fun χ _ => ?_
  rw [Units.val_neg, ← neg_one_mul (y : ZMod q), map_mul]
  ring

noncomputable def unitTransform (P : (ZMod q)ˣ → ℝ) (χ : DirichletCharacter ℂ q) : ℂ :=
  ∑ x : (ZMod q)ˣ, (P x : ℂ) * χ x

theorem odd_projection (P : (ZMod q)ˣ → ℝ) :
    (2:ℝ) * ∑ χ : DirichletCharacter ℂ q, (if χ (-1) = -1 then ‖unitTransform P χ‖^2 else 0) =
      q.totient * ∑ y : (ZMod q)ˣ, (P y^2 - P (-y)*P y) := by
  apply Complex.ofReal_injective
  push_cast
  have hw (χ : DirichletCharacter ℂ q) :
      (2:ℂ) * (if χ (-1) = -1 then (‖unitTransform P χ‖ : ℂ)^2 else 0) =
      (1 - χ (-1)) * (conj (unitTransform P χ) * unitTransform P χ) := by
    rcases χ.even_or_odd with h|h
    · rw [show χ (-1) = 1 from h]
      norm_num
    · rw [show χ (-1) = -1 from h, ite_eq_left rfl, mul_comm (conj _), Complex.mul_conj,
        ← Complex.sq_norm, Complex.ofReal_pow]
      ring
  rw [mul_sum]
  simp only [apply_ite Complex.ofReal, Complex.ofReal_pow, Complex.ofReal_zero]
  simp_rw [hw]
  simp only [unitTransform, map_sum, map_mul, Complex.conj_ofReal, mul_sum, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro y _
  rw [sum_comm]
  have he (x : (ZMod q)ˣ) :
      (∑ χ : DirichletCharacter ℂ q,
        (1 - χ (-1)) * ((P x : ℂ) * conj (χ x) * ((P y : ℂ) * χ y))) =
      (P x : ℂ)*P y * ((if x = y then (q.totient : ℂ) else 0) -
        (if x = -y then (q.totient : ℂ) else 0)) := by
    rw [← odd_kernel, mul_sum]
    exact sum_congr rfl fun χ _ => by ring
  simp_rw [he, mul_sub, mul_ite, mul_zero]
  rw [sum_sub_distrib]
  simp
  ring

theorem signed_swap (x : ℝ) :
    x*x + (-x)*(-x) = 2*x^2 ∧ x*(-x) + (-x)*x = -2*x^2 ∧
    |x*x + (-x)*(-x)| = |x*(-x) + (-x)*x| := by
  have h : x*(-x) + (-x)*x = -(x*x + (-x)*(-x)) := by ring
  rw [h, abs_neg]
  exact ⟨by ring, by ring, rfl⟩

theorem conductor_budget {x c θ : ℝ} (hx : x ≤ 35/48) (hc : c < 3/4)
    (ht : θ ≤ 1/6) (hn : 0 ≤ c) :
    max c x + 2*c*θ < 1 := by
  rw [max_def]
  split <;> nlinarith

theorem lindelof_budget {x c : ℝ} (hx : x ≤ 35/48) (hc : c < 1) :
    max c x + 2*c*0 < 1 := by
  rw [max_def]
  split <;> linarith

end B33

#print axioms B33.unit_char_sum
#print axioms B33.odd_kernel
#print axioms B33.odd_projection
#print axioms B33.signed_swap
#print axioms B33.conductor_budget
#print axioms B33.lindelof_budget
