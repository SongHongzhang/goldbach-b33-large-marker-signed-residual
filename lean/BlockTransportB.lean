import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bblocktransport_telescope (f : ℕ → ℕ → ℝ) (n m : ℕ) :
    (∑ i ∈ range n, ∑ j ∈ range m,
      ((f (i+1) (j+1)-f (i+1) j) - (f i (j+1)-f i j))) =
      f n m - f n 0 - (f 0 m - f 0 0) := by
  have h (i : ℕ) :
      (∑ j ∈ range m, ((f (i+1) (j+1)-f (i+1) j) - (f i (j+1)-f i j))) =
      (f (i+1) m - f (i+1) 0) - (f i m - f i 0) := by
    rw [sum_sub_distrib, sum_range_sub, sum_range_sub]
  simp only [h]
  exact sum_range_sub (fun i => f i m - f i 0) n

theorem bblocktransport_jump (a b c d : ℝ) (h : a-b-(c-d) ≠ 0) :
    (a ≠ b ∨ c ≠ d) ∧ (a ≠ c ∨ b ≠ d) := by
  constructor
  · by_cases e : a = b
    · exact Or.inr (fun t => h (by rw [e,t]; ring))
    · exact Or.inl e
  · by_cases e : a = c
    · exact Or.inr (fun t => h (by rw [e,t]; ring))
    · exact Or.inl e

theorem bblocktransport_packet (a u v : ℝ) (ha : 0 ≤ a) :
    2*a*u*v ≤ a*u^2 + a*v^2 := by
  nlinarith [mul_nonneg ha (sq_nonneg (u-v))]

theorem bblocktransport_schur {I J : Type*} [Fintype I] [Fintype J]
    (a : I → J → ℝ) (u : I → ℝ) (v : J → ℝ) (r : ℝ)
    (hn : ∀ i j, 0 ≤ a i j)
    (hr : ∀ i, (∑ j : J, a i j) ≤ r) (hc : ∀ j, (∑ i : I, a i j) ≤ r) :
    (∑ i : I, ∑ j : J, 2*a i j*u i*v j) ≤
      r*(∑ i : I, u i^2)+r*(∑ j : J, v j^2) := by
  apply le_trans (sum_le_sum (s := univ) fun i _ =>
    sum_le_sum (s := univ) fun j _ => bblocktransport_packet (a i j) (u i) (v j) (hn i j))
  simp only [sum_add_distrib]
  apply add_le_add
  · rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hr i) (sq_nonneg _)
  · rw [sum_comm, mul_sum]
    refine sum_le_sum fun j _ => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hc j) (sq_nonneg _)

theorem bblocktransport_hull (d x y m : ℝ)
    (hd : 0 < d) (_hx : 0 ≤ x) (hy : 0 ≤ y) (hm : m ≤ d) (h : x*d+y ≤ m) :
    x ≤ 1 := by
  by_contra! h'
  nlinarith

end B33

#print axioms B33.bblocktransport_telescope
#print axioms B33.bblocktransport_jump
#print axioms B33.bblocktransport_packet
#print axioms B33.bblocktransport_schur
#print axioms B33.bblocktransport_hull
