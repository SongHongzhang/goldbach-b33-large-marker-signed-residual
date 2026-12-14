import Mathlib

namespace B33
open Finset ZMod AddChar
open scoped ComplexConjugate

theorem twist_orth {q : ℕ} [NeZero q] (a b : ZMod q) :
    (∑ t : ZMod q, stdAddChar (a*t) * conj (stdAddChar (b*t))) =
      if a = b then (q:ℂ) else 0 := by
  have hc (x : ZMod q) : conj (stdAddChar x) = stdAddChar (-x) := by
    rw [stdAddChar_apply, stdAddChar_apply, map_neg_eq_inv, Circle.coe_inv_eq_conj]
  simp_rw [hc, ← map_add_eq_mul, ← sub_eq_add_neg, ← sub_mul]
  split_ifs with h
  · simp [h, map_zero_eq_one]
  · exact sum_eq_zero_of_ne_one (isPrimitive_stdAddChar q (sub_ne_zero.mpr h))

/-- Recombine all reduced twists of the same denominator before applying a sieve. -/
theorem twist_energy {q : ℕ} [NeZero q] {ι : Type*} (s : Finset ι)
    (a : ι → ZMod q) (ha : Set.InjOn a ↑s) (w : ι → ℂ) :
    (∑ t : ZMod q, ‖∑ i ∈ s, w i * stdAddChar (a i*t)‖^2) =
      (q:ℝ) * ∑ i ∈ s, ‖w i‖^2 := by
  have hn (z : ℂ) : ((‖z‖^2 : ℝ):ℂ) = z*conj z := by
    rw [Complex.sq_norm, Complex.mul_conj]
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum, Complex.ofReal_mul, Complex.ofReal_sum, Complex.ofReal_natCast]
  simp only [hn, map_sum, map_mul, sum_mul, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]
  have h (j : ι) :
      (∑ t : ZMod q, w j * stdAddChar (a j*t) *
        (conj (w i)*conj (stdAddChar (a i*t)))) =
      w j * conj (w i) * (if a j = a i then (q:ℂ) else 0) := by
    rw [← twist_orth, mul_sum]
    exact sum_congr rfl (fun t _ => by ring)
  simp_rw [h]
  rw [sum_eq_single_of_mem i hi]
  · simp [mul_comm]
  · intro j hj hji
    rw [ite_eq_right (fun he => hji (ha hj hi he)), mul_zero]

theorem twist_permutation {q : ℕ} (u : (ZMod q)ˣ) :
    Function.Injective (fun a : (ZMod q)ˣ => ((u*a⁻¹ : (ZMod q)ˣ) : ZMod q)) := by
  intro a b he
  exact inv_injective (mul_left_cancel (Units.ext he))

theorem twist_scale {F q T M N b : ℝ} (hf : 0 < F) (ht : 0 < T)
    (hb : 0 < b) (hn : N = b*T) :
    let Y := F*q/T
    T*(1+M*Y/F) = N/b+M*q := by
  dsimp
  rw [hn]
  field_simp

theorem twist_short {l y q : ℝ} (hl : 0 ≤ l) (hq : q ≤ y) :
    0.39*(l-y)+(q-l)/2 ≤ 0.11*q := by
  linarith

theorem twist_cusp {a q r b d : ℤ} (h : a*r*d-b*q = 1) :
    Matrix.det (!![a*r,b; q*r,d*r] : Matrix (Fin 2) (Fin 2) ℤ) = r ∧
    a*r*(-d)+1 = -(b*q) := by
  rw [Matrix.det_fin_two]
  change a*r*(d*r)-b*(q*r) = r ∧ _
  constructor
  · linear_combination r*h
  · linear_combination -h

end B33

#print axioms B33.twist_orth
#print axioms B33.twist_energy
#print axioms B33.twist_permutation
#print axioms B33.twist_scale
#print axioms B33.twist_short
#print axioms B33.twist_cusp
