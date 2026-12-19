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

theorem bweightedanchor_expand {I J : Type*} [Fintype I] [Fintype J]
    (a b : I → J → ℝ) :
    (∑ x : J, ∑ y : J, (∑ i : I, a i x*b i y)^2) =
      ∑ i : I, ∑ l : I, (∑ x : J, a i x * a l x) * (∑ y : J, b i y * b l y) := by
  simp only [sq, sum_mul, mul_sum]
  conv_lhs =>
    enter [2, x]
    rw [sum_comm]
    enter [2, i]
    rw [sum_comm]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun l _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun x _ => ?_
  refine sum_congr rfl fun y _ => ?_
  ring

theorem bweightedanchor_count (k a b : ℤ) (ha : a ≠ 0) :
    (a*k=a*b) ↔ k=b := by
  exact ⟨fun h => mul_left_cancel₀ ha h, fun h => by rw [h]⟩

theorem bweightedanchor_schur (a b : ℝ) : 2*|a*b| ≤ a^2+b^2 := by
  rw [abs_mul]
  nlinarith [sq_nonneg (|a| - |b|),sq_abs a,sq_abs b]

theorem bweightedanchor_dual (z t : ℝ) (ht : 0 ≤ t)
    (h : z^2 ≤ t*z) : z ≤ t := by
  by_contra! hn
  nlinarith [mul_pos (sub_pos.mpr hn) (show 0 < z by linarith)]

theorem bweightedanchor_cost (k h q : ℝ) (hk : 0 < k) (hh : 0 < h) :
    (h*k^3+q^2*h*k+q*k^3)/(h*k^4) =
      1/k+q^2/k^3+q/(h*k) := by field_simp

theorem bweightedanchor_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    0 < z₀ → 21.53 < k-2*z₀ ∧ 32.51 < d-2*z₀ ∧
    x-3*k < t ∧ -k < t ∧ 2*t-2*z₀ = 2*(t-z₀) := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bweightedanchor_expand
#print axioms B33.bweightedanchor_count
#print axioms B33.bweightedanchor_schur
#print axioms B33.bweightedanchor_dual
#print axioms B33.bweightedanchor_cost
#print axioms B33.bweightedanchor_window
