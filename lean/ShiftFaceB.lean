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

theorem bshiftface_square {I J : Type*} [Fintype I] [Fintype J]
    (f : I → J → ℝ) :
    (∑ i : I, ∑ j : J, ∑ u : J, f i j * f i u) =
    ∑ i : I, (∑ j : J, f i j)^2 := by
  simp only [sq, sum_mul, mul_sum]
  exact sum_congr rfl fun _ _ => sum_comm

theorem bshiftface_omit (a b c ab ac bc abc : ℝ)
    (hab : 0 ≤ ab) (hac : 0 ≤ ac) (hbc : 0 ≤ bc) :
    a+b+c-ab-ac-bc+abc ≤ a+b+c+abc := by linarith

theorem bshiftface_gram {I J : Type*} [Fintype I] [Fintype J]
    (f : I → J → ℝ) (v : I → ℝ) :
    (∑ j : J, (∑ i : I, v i * f i j)^2) =
    ∑ i : I, ∑ u : I, (∑ j : J, f i j * f u j) * (v i * v u) := by
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun u _ => ?_
  refine sum_congr rfl fun j _ => ?_
  ring

theorem bshiftface_interp (u t : ℝ) :
    2*t*u^4 ≤ t^2*u^2 + u^6 := by
  nlinarith [sq_nonneg (t*u-u^3)]

theorem bshiftface_cross (a b c d : ℤ) (h : a*d=b*c)
    (u v : ℤ) (h1 : u*a=v*c) (ha : a ≠ 0) : u*b=v*d := by
  apply mul_left_cancel₀ ha
  calc
    _ = (u*a)*b := by ring
    _ = v*(b*c) := by rw [h1]; ring
    _ = _ := by rw [← h]; ring

theorem bshiftface_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let y₀ := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+y₀
    let m := k-z₀
    0 < z₀ →
    x < 3*m ∧ x-3*k < y₀-z₀ ∧ -k < y₀-z₀ ∧
    3*y₀/2-m < 2*(y₀-z₀)-0.79 ∧ d-x-m < 2*(y₀-z₀)-0.29 ∧
    y₀-2*m < 2*(y₀-z₀)-19 ∧ -3*m < 2*(y₀-z₀)-27 := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bshiftface_square
#print axioms B33.bshiftface_omit
#print axioms B33.bshiftface_gram
#print axioms B33.bshiftface_interp
#print axioms B33.bshiftface_cross
#print axioms B33.bshiftface_window
