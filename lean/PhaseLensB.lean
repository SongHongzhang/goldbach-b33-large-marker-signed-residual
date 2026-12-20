import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Prime.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bphaselens_identity {F : Type*} [Field F] (t i j h l a w : F)
    (hh : h ≠ 0) (hl : l ≠ 0) (ht : a^2*t=h^2*w) :
    a^2*t*(i/h-j/l)^2 = w*(i-j*h/l)^2 := by
  rw [ht]
  field_simp

theorem bphaselens_unique (b c v w : ℤ)
    (hp : Prime b) (hc : 0 < c) (hb : 0 < b)
    (hq : Prime c) (hv : ¬b ∣ v) (he : c^2*v=b^2*w) : b=c := by
  have hd : b ∣ c^2*v := by
    rw [he]
    exact dvd_mul_of_dvd_left (dvd_pow_self _ (by decide : 2 ≠ 0)) _
  have h : b ∣ c := hp.dvd_of_dvd_pow ((hp.dvd_or_dvd hd).resolve_right hv)
  obtain ⟨k,hk⟩ := h
  have hu : IsUnit k := (hq.irreducible.isUnit_or_isUnit hk).resolve_left hp.not_isUnit
  rcases Int.isUnit_iff.mp hu with h₁|h₁
  · rw [h₁,mul_one] at hk
    exact hk.symm
  · rw [h₁,mul_neg_one] at hk
    linarith

theorem bphaselens_mask {ι : Type*} (S : Finset ι) (f g : ι → ℝ)
    (a b : ℝ) (ha : ∑ i ∈ S, (f i)^2 ≤ a) (hb : ∑ i ∈ S, (g i)^2 ≤ b) :
    (∑ i ∈ S, f i*g i)^2 ≤ a*b := by
  have h := sum_nonneg (s := S) (fun i _ => sq_nonneg (f i))
  exact (sum_mul_sq_le_sq_mul_sq S f g).trans
    (mul_le_mul ha hb (sum_nonneg fun i _ => sq_nonneg _) (h.trans ha))

theorem bphaselens_cost (N H K L M V : ℝ)
    (hn : 0 < N) (hh : 0 < H) (hk : 0 < K) (hl : 0 < L) :
    (N*K*L^2*M*V)/(N*H*K*L^2) = M*V/H := by field_simp

theorem bphaselens_center : 11+2*51-85=(28:ℝ) ∧
    51-4.6-max 24.95 28=(18.4:ℝ) ∧ (51:ℝ)-24.95-22-4.1= -0.05 := by norm_num

end B33

#print axioms B33.bphaselens_identity
#print axioms B33.bphaselens_unique
#print axioms B33.bphaselens_mask
#print axioms B33.bphaselens_cost
#print axioms B33.bphaselens_center
