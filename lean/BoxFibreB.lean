import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bboxfibre_square {G : Type*} [CommGroup G] [Fintype G] (x : G)
    (f g : G → ℂ) :
    (∑ a : G, ∑ b : G, f a * g (x*b)) = (∑ a : G, f a) * (∑ b : G, g b) := by
  rw [sum_mul]
  refine sum_congr rfl fun a _ => ?_
  rw [← mul_sum]
  exact congrArg (fun z => f a * z) (Equiv.sum_comp (Equiv.mulLeft x) g)

theorem bboxfibre_pair {G : Type*} [Fintype G] (f : G → ℂ) :
    (∑ a : G, ∑ b : G, f a * f b) = (∑ a : G, f a)^2 := by
  rw [sq, sum_mul]
  simp only [mul_sum]

theorem bboxfibre_phase (x y a b t : ℂ) (hx : x ≠ 0) (hy : y ≠ 0)
    (ha : a ≠ 0) (hb : b ≠ 0) (ht : t ≠ 0) :
    t^2/(x*a*(y*b))/(t/(a*b)) = t/(x*y) := by field_simp

theorem bboxfibre_cost (q h k r : ℝ) (hq : q ≠ 0) (hh : h ≠ 0)
    (hk : k ≠ 0) (hr : r ≠ 0) :
    h*(q^2/(h*k*r))*k^4/q = q*k^3/r ∧
    h^2*(q^2/(h*k*r))*k^4/(q*k^3/r)^2 = h*r/k^3 := by
  constructor <;> field_simp

theorem bboxfibre_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    51.99 < 2*x-d-k-27 ∧ 2*x-d-k-27 < x ∧ d+27 < 3*k ∧
    p-l+(x-d-27-k)/2 < -0.10 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bboxfibre_square
#print axioms B33.bboxfibre_pair
#print axioms B33.bboxfibre_phase
#print axioms B33.bboxfibre_cost
#print axioms B33.bboxfibre_window
