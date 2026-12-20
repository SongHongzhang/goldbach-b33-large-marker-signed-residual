import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcommonlists_average {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^2 ≤ (s.card:ℝ) * ∑ i ∈ s, (x i)^2 := by
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
    sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) x

theorem bcommonlists_norm (u v z : ℝ) (b c : ℕ) (hu : 0 < u) (hv : 0 ≤ v)
    (h : v ≤ u) (hz : 0 ≤ z) :
    v^b*(u*z)^c / u^(b+c) ≤ z^c := by
  rw [div_le_iff₀ (by positivity),pow_add,mul_pow]
  calc
    _ ≤ u^b*(u^c*z^c) := by gcongr
    _ = _ := by ring

theorem bcommonlists_weight (x u : ℝ) (m : ℕ) (hu : 0 < u) :
    u*(x/u^(m+1))=x/u^m := by
  rw [pow_succ]
  field_simp

theorem bcommonlists_absorb (x z y c : ℝ) (m : ℕ) (hx : 0 < x)
    (h : x^(m+1) ≤ y + c*z*x^m) :
    x ≤ 2*c*z ∨ x^(m+1) ≤ 2*y := by
  by_cases h0 : x ≤ 2*c*z
  · exact Or.inl h0
  right
  have hh := mul_lt_mul_of_pos_right (lt_of_not_ge h0) (pow_pos hx m)
  rw [pow_succ] at h ⊢
  linarith

theorem bcommonlists_center :
    2*(40-27.1)+11-(3*40-85)/2=(19.3:ℝ) ∧
    19.3-13.8=(5.5:ℝ) ∧ 19.3+6.5=(25.8:ℝ) := by norm_num

theorem bcommonlists_delta (h A d e x y z : ℤ)
    (hd : A*d-z=h*x) (he : A*e-z=h*y) : h ∣ A*(d-e) := by
  refine ⟨x-y, ?_⟩
  rw [mul_sub,mul_sub,← hd,← he]
  ring

theorem bcommonlists_product (A C g h r t s q n : ℤ)
    (hd : A*(t-r)-C*g*h*r*t*s=q*n) :
    r*t ∣ A*(t-r)-q*n := by
  refine ⟨C*g*h*s, ?_⟩
  rw [← hd]
  ring

theorem bcommonlists_lift :
    25.8+11=(36.8:ℝ) ∧ 36.8-19.3=(17.5:ℝ) := by norm_num

end B33

#print axioms B33.bcommonlists_average
#print axioms B33.bcommonlists_norm
#print axioms B33.bcommonlists_weight
#print axioms B33.bcommonlists_absorb
#print axioms B33.bcommonlists_center
#print axioms B33.bcommonlists_delta
#print axioms B33.bcommonlists_product
#print axioms B33.bcommonlists_lift
