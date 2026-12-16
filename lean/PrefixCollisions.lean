import Mathlib

namespace B33

-- Odd orthogonality from the earlier projection, included for standalone checking.
open Finset DirichletCharacter
open scoped ComplexConjugate

variable {q : ℕ} [NeZero q]

theorem pc_char_sum (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, conj (χ x) * χ y) =
      if x = y then (q.totient : ℂ) else 0 := by
  have h (χ : DirichletCharacter ℂ q) : conj (χ x) = χ (x : ZMod q)⁻¹ := by
    change star (χ x) = _
    rw [MulChar.star_apply', MulChar.inv_apply, Ring.inverse_unit, ZMod.inv_coe_unit]
  simp_rw [h]
  rw [sum_char_inv_mul_char_eq ℂ x.isUnit]
  simp [Units.ext_iff]

theorem pc_kernel (x y : (ZMod q)ˣ) :
    (∑ χ : DirichletCharacter ℂ q, (1 - χ (-1)) * (conj (χ x) * χ y)) =
      (if x = y then (q.totient : ℂ) else 0) -
      (if x = -y then (q.totient : ℂ) else 0) := by
  rw [← pc_char_sum x y, ← pc_char_sum x (-y), ← sum_sub_distrib]
  refine sum_congr rfl fun χ _ => ?_
  rw [Units.val_neg, ← neg_one_mul (y : ZMod q), map_mul]
  ring

noncomputable def pcTransform (P : (ZMod q)ˣ → ℝ) (χ : DirichletCharacter ℂ q) : ℂ :=
  ∑ x : (ZMod q)ˣ, (P x : ℂ) * χ x

theorem pc_projection (P : (ZMod q)ˣ → ℝ) :
    (2:ℝ) * ∑ χ : DirichletCharacter ℂ q, (if χ (-1) = -1 then ‖pcTransform P χ‖^2 else 0) =
      q.totient * ∑ y : (ZMod q)ˣ, (P y^2 - P (-y)*P y) := by
  apply Complex.ofReal_injective
  push_cast
  have hw (χ : DirichletCharacter ℂ q) :
      (2:ℂ) * (if χ (-1) = -1 then (‖pcTransform P χ‖ : ℂ)^2 else 0) =
      (1 - χ (-1)) * (conj (pcTransform P χ) * pcTransform P χ) := by
    rcases χ.even_or_odd with h|h
    · rw [show χ (-1) = 1 from h]
      norm_num
    · rw [show χ (-1) = -1 from h, ite_eq_left rfl, mul_comm (conj _), Complex.mul_conj,
        ← Complex.sq_norm, Complex.ofReal_pow]
      ring
  rw [mul_sum]
  simp only [apply_ite Complex.ofReal, Complex.ofReal_pow, Complex.ofReal_zero]
  simp_rw [hw]
  simp only [pcTransform, map_sum, map_mul, Complex.conj_ofReal, mul_sum, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro y _
  rw [sum_comm]
  have he (x : (ZMod q)ˣ) :
      (∑ χ : DirichletCharacter ℂ q,
        (1 - χ (-1)) * ((P x : ℂ) * conj (χ x) * ((P y : ℂ) * χ y))) =
      (P x : ℂ)*P y * ((if x = y then (q.totient : ℂ) else 0) -
        (if x = -y then (q.totient : ℂ) else 0)) := by
    rw [← pc_kernel, mul_sum]
    exact sum_congr rfl fun χ _ => by ring
  simp_rw [he, mul_sub, mul_ite, mul_zero]
  rw [sum_sub_distrib]
  simp
  ring

noncomputable def pcTriple (P : (ZMod q)ˣ → ℝ) (x : (ZMod q)ˣ) : ℝ :=
  ∑ a, ∑ b, ∑ c, if x = a*b*c then P a * P b * P c else 0

theorem pc_cube (P : (ZMod q)ˣ → ℝ) (χ : DirichletCharacter ℂ q) :
    pcTransform (pcTriple P) χ = (pcTransform P χ)^3 := by
  unfold pcTransform pcTriple
  rw [pow_succ, sq]
  simp only [Complex.ofReal_sum, sum_mul, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun a _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun b _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun c _ => ?_
  simp only [apply_ite Complex.ofReal, Complex.ofReal_zero, ite_mul, zero_mul,
    sum_ite_eq', mem_univ, ite_true, Complex.ofReal_mul, Units.val_mul, map_mul]
  ring

theorem pc_reflect (P : (ZMod q)ˣ → ℝ) :
    (∑ y, (P y-P (-y))^2) = 2 * ∑ y, (P y^2 - P (-y)*P y) := by
  have h : (∑ y, P (-y)^2) = ∑ y, P y^2 :=
    Equiv.sum_comp (Equiv.neg _) (fun y => P y^2)
  have h' : ∀ y, (P y-P (-y))^2 = P y^2 + P (-y)^2 - 2*(P (-y)*P y) :=
    fun y => by ring
  simp_rw [h']
  rw [sum_sub_distrib, sum_add_distrib, h, ← mul_sum, sum_sub_distrib]
  ring

theorem pc_sixth (P : (ZMod q)ˣ → ℝ) :
    (4:ℝ) * ∑ χ : DirichletCharacter ℂ q, (if χ (-1) = -1 then ‖pcTransform P χ‖^6 else 0) =
      q.totient * ∑ y, (pcTriple P y - pcTriple P (-y))^2 := by
  have h := pc_projection (pcTriple P)
  simp_rw [pc_cube, norm_pow, ← pow_mul] at h
  rw [pc_reflect]
  change 2 * ∑ χ : DirichletCharacter ℂ q, (if χ (-1) = -1 then ‖pcTransform P χ‖^6 else 0) = _ at h
  linarith

theorem pc_conductor {t s w : ℝ} (ht : t ≤ 1) (hw : w < 7/18)
    (he : 7/6 ≤ s+3*w) (h₄ : s+2*w ≤ max t (7/9))
    (hc : s+2*w ≤ 7/9 ∨ s+4*w ≤ max (t/2+7/9) (max (4*t/3) (t+14/45))) :
    t = 1 ∧ s = 2/3 ∧ w = 1/6 := by
  rcases le_max_iff.mp h₄ with h | h
  · rcases hc with h' | h'
    · linarith
    rcases le_max_iff.mp h' with h' | h'
    · linarith
    rcases le_max_iff.mp h' with h' | h'
    · refine ⟨?_,?_,?_⟩ <;> linarith
    · linarith
  · linarith

theorem pc_prefix {s z l : ℝ} (hs : s = 2/3) (hz : 5/18 ≤ z)
    (hl : s+6*z ≤ max (1+3*l) (6*l)) (hu : l ≤ 7/18) :
    l = 7/18 ∧ z = 5/18 := by
  rcases le_max_iff.mp hl with h | h
  · linarith
  constructor <;> linarith

end B33
#print axioms B33.pc_char_sum
#print axioms B33.pc_kernel
#print axioms B33.pc_projection
#print axioms B33.pc_cube
#print axioms B33.pc_reflect
#print axioms B33.pc_sixth
#print axioms B33.pc_conductor
#print axioms B33.pc_prefix
