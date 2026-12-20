import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem browsplit_gate (x p : ℝ) (h : x=0 ∨ x=1) :
    x / p * ((1-x)/(1-p)) = 0 := by
  rcases h with h|h <;> simp [h]

theorem browsplit_weights (p : ℝ) (hp : p < 1) (a b : ℕ)
    (hle : b ≤ a) :
    (1-p)^b * ((1/(1-p))^a) = (1/(1-p))^(a-b) := by
  have hv : 1-p ≠ 0 := by linarith
  conv_lhs =>
    rhs
    rw [← Nat.add_sub_of_le hle, pow_add]
  rw [← mul_assoc, ← mul_pow]
  simp [hv]

theorem browsplit_active (x y p : ℝ) (hx : x=0 ∨ x=1) (hy : y=0 ∨ y=1)
    (hp : 0 < p) :
    ((x-y)/p)^2 ≤ (1/p)*(x/p+y/p) := by
  rcases hx with hx|hx <;> rcases hy with hy|hy <;>
    rw [hx,hy] <;> field_simp <;> norm_num

theorem browsplit_load {ι : Type*} (S : Finset ι) (x : ι → ℝ) (d : ℝ)
    (h : (S.card:ℝ) ≤ d) :
    (∑ i ∈ S, x i)^2 ≤ d*∑ i ∈ S, (x i)^2 := by
  have hh := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) x
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right h (sum_nonneg fun _ _ => sq_nonneg _))

theorem browsplit_exponent (i : ℝ) (hi : 1 ≤ i) :
    (8-i)/8+3*i/64 ≤ 59/64 := by linarith

theorem browsplit_center :
    4*(6.125+27.1-40)+27.1=(0:ℝ) ∧
      4*(6.05+27.1-40)+27.1=(-0.3:ℝ) := by norm_num

end B33

#print axioms B33.browsplit_gate
#print axioms B33.browsplit_weights
#print axioms B33.browsplit_active
#print axioms B33.browsplit_load
#print axioms B33.browsplit_exponent
#print axioms B33.browsplit_center
