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

theorem bslicemajor_degree {I : Type*} [Fintype I] (a : I → I → ℝ) (v : I → ℝ)
    (m : ℝ) (ha : ∀ i j, 0 ≤ a i j)
    (hr : ∀ i, ∑ j, a i j ≤ m) (hc : ∀ j, ∑ i, a i j ≤ m) :
    2*(∑ i, ∑ j, a i j * |v i*v j|) ≤ 2*m*(∑ i, (v i)^2) := by
  have aux (i j : I) : 2*(a i j * |v i*v j|) ≤
      (a i j * (v i)^2 + a i j * (v j)^2) := by
    rw [abs_mul]
    have h : 2*(|v i| * |v j|) ≤ (v i)^2+(v j)^2 := by
      nlinarith [sq_nonneg (|v i| - |v j|), sq_abs (v i), sq_abs (v j)]
    nlinarith [mul_le_mul_of_nonneg_left h (ha i j)]
  have row : (∑ i, ∑ j, a i j * (v i)^2) ≤ m * ∑ i, (v i)^2 := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hr i) (sq_nonneg _)
  have col : (∑ i, ∑ j, a i j * (v j)^2) ≤ m * ∑ j, (v j)^2 := by
    rw [sum_comm, mul_sum]
    refine sum_le_sum fun j _ => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hc j) (sq_nonneg _)
  have h := sum_le_sum (s := univ) fun i _ =>
    sum_le_sum (s := univ) fun j _ => aux i j
  simp only [sum_add_distrib, ← mul_sum] at h
  linarith

theorem bslicemajor_collision (n p u : ℝ) (hu : 0 ≤ u)
    (hnp : n ≤ p) (h : n^2 ≤ p+u*n) : n^2 ≤ (1+u)*p := by
  nlinarith [mul_le_mul_of_nonneg_left hnp hu]

theorem bslicemajor_cost (q h k r : ℝ) (hq : q ≠ 0) (hh : h ≠ 0)
    (hk : k ≠ 0) (hr : r ≠ 0) :
    (h^2*k^2/q)*(q^2/r^2)/(h*k^2)^2 = q/(k^2*r^2) := by
  field_simp

theorem bslicemajor_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) (e f : ℝ)
    (_he : 0 ≤ e) (_hf : 0 ≤ f) (_hef : 2*e+f ≤ 7.32) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let m := k-z₀
    0 < z₀ → d-x < t-z₀-1.76 ∧
    2*x-d-4*k+2*e+f-m < 2*(t-z₀) ∧
    x/2-2*k+3.78-m < 2*(t-z₀) := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bslicemajor_degree
#print axioms B33.bslicemajor_collision
#print axioms B33.bslicemajor_cost
#print axioms B33.bslicemajor_window
