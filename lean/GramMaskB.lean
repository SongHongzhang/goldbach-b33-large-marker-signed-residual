import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bgrammask_expand {I J : Type*} [Fintype I] [Fintype J]
    (x : I → J → ℝ) (g : I → ℝ) :
    (∑ j : J, (∑ i : I, g i * x i j)^2) =
      ∑ i : I, ∑ l : I, g i * g l * (∑ j : J, x i j * x l j) := by
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun l _ => ?_
  refine sum_congr rfl fun j _ => ?_
  ring

theorem bgrammask_tensor {I J : Type*} [Fintype I] [Fintype J]
    (x u : I → ℝ) (y v : J → ℝ) :
    (∑ i : I, ∑ j : J, (x i*y j)*(u i*v j)) =
      (∑ i : I, x i*u i) * (∑ j : J, y j*v j) := by
  rw [sum_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j _ => ?_
  ring

theorem bgrammask_absorb (r t a m : ℝ) (hp : 0 < t) (ht : t ≤ r+a)
    (hm : a^2 ≤ m*t) : t ≤ 2*r+m := by
  by_contra! h
  nlinarith [sq_nonneg (a-t), mul_pos hp (show 0 < t-2*r-m by linarith), mul_le_mul_of_nonneg_left ht hp.le]

theorem bgrammask_slice (x y z : ℝ) (hy : 0 ≤ y) (h : |x| ≤ z) :
    |x| * y ≤ z*y := mul_le_mul_of_nonneg_right h hy

theorem bgrammask_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    25.94 < k+(x-d)/2-27 ∧ k+(x-d)/2-27 < k ∧
    (x+(x-d)/2-27)/4 < k+(x-d)/2-27 ∧
    p-l+(x-d-27-k)/2 < -0.10 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bgrammask_scale (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let c₀ := 2*(p-l+0.10)+(x-d)/2-k
    c₀ < 9.236 ∧ c₀ < 27-(x-d)/2 ∧
    (x-c₀)/4 < k-c₀ ∧ p-l+((x-d)/2-k-c₀)/2 = -0.10 ∧
    p-l+(x-3*k)/2 < -0.10 ∧ p-l-k/2 < -0.10 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bgrammask_expand
#print axioms B33.bgrammask_tensor
#print axioms B33.bgrammask_absorb
#print axioms B33.bgrammask_slice
#print axioms B33.bgrammask_window
#print axioms B33.bgrammask_scale
