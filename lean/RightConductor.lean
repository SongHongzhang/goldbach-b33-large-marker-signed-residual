import Mathlib

namespace B33
open Finset DirichletCharacter
open scoped ComplexConjugate

variable {q : ℕ} [NeZero q]

theorem rc_orth (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, conj (χ x) * χ y) =
      if x = y then (q.totient : ℂ) else 0 := by
  have h (χ : DirichletCharacter ℂ q) : conj (χ x) = χ (x : ZMod q)⁻¹ := by
    change star (χ x) = _
    rw [MulChar.star_apply', MulChar.inv_apply, Ring.inverse_unit, ZMod.inv_coe_unit]
  simp_rw [h]
  rw [sum_char_inv_mul_char_eq ℂ x.isUnit]
  simp [Units.ext_iff]

theorem rc_kernel (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, χ (-1) * (conj (χ x) * χ y)) =
      if x = -y then (q.totient : ℂ) else 0 := by
  rw [← rc_orth x (-y)]
  refine sum_congr rfl fun χ _ => ?_
  rw [Units.val_neg, ← neg_one_mul (y : ZMod q), map_mul]
  ring

theorem rc_pair (A B : (ZMod q)ˣ → ℂ) :
    (∑ χ : DirichletCharacter ℂ q,
      χ (-1) * ((∑ x, A x * conj (χ x)) * (∑ y, B y * χ y))) =
      q.totient * ∑ y, A (-y) * B y := by
  simp only [mul_sum, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun y _ => ?_
  rw [sum_comm]
  have he (x : (ZMod q)ˣ) :
      (∑ χ : DirichletCharacter ℂ q,
       χ (-1) * (A x * conj (χ x) * (B y * χ y))) =
       A x * B y * (if x = -y then (q.totient : ℂ) else 0) := by
    rw [← rc_kernel, mul_sum]
    exact sum_congr rfl fun χ _ => by ring
  simp_rw [he, mul_ite, mul_zero]
  simp
  ring

theorem rc_length {a r i : ℝ} (hs : a+r ≤ 1.0855) (hd : 0.06255 ≤ a-r)
    (hi : i ≤ 1/16) : r ≤ 0.511475 ∧ r+i ≤ 0.573975 := by constructor <;> linarith

theorem rc_sixth {x c w r : ℝ} (hx : x ≤ 0.573975) (hc : c < 0.8278075)
    (hw : 0.1721925 ≤ w) (hr : r+2*w ≤ c) :
    w+5*r/6+max (c/6+x/2) (c/2) < 1 ∧ x+c/2 < 1 := by
  rw [max_def]
  split <;> constructor <;> linarith

theorem rc_mixed {ι : Type*} (s : Finset ι) (a v : ι → ℝ) :
    (∑ i ∈ s, (a i * v i)^2)^2 ≤ (∑ i ∈ s, a i^4)*(∑ i ∈ s, v i^4) := by
  simp_rw [mul_pow, show 4 = 2*2 by decide, pow_mul]
  exact sum_mul_sq_le_sq_mul_sq s _ _

theorem rc_cut {x c : ℝ} (hx : x ≤ 0.573975) (hc : c < 0.85205) :
    (max c (2*x)+c)/2 < 1 := by
  rw [max_def]
  split <;> linarith

theorem rc_split {x i c : ℝ} (hx : x ≤ 0.511475) (hi : i ≤ 1/16)
    (hc : c < 0.488525*42/23) :
    max c (2*x)/2 + max c (14*i)/14 + (3/7+1/21)*c < 1 := by
  simp only [max_def]
  split_ifs <;> linarith

end B33

#print axioms B33.rc_orth
#print axioms B33.rc_kernel
#print axioms B33.rc_pair
#print axioms B33.rc_length
#print axioms B33.rc_sixth
#print axioms B33.rc_mixed
#print axioms B33.rc_cut
#print axioms B33.rc_split
