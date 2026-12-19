import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

open scoped ComplexConjugate

theorem bscalefilter_product {G : Type*} [CommGroup G] (k l w v : G)
    (u z : G →* ℂ) :
    u (k*w/(l*v)) * z (k*v/(l*w)) =
      u (k/l) * z (k/l) * (u (w/v) * z (v/w)) := by
  have e : ∀ x y : G, k*x/(l*y) = k/l*(x/y) := by
    intro x y
    simp only [div_eq_mul_inv, mul_inv_rev]
    ac_rfl
  rw [e, e, map_mul, map_mul z]
  ring

theorem bscalefilter_square {I : Type*} [Fintype I] (z : I → ℂ) :
    (∑ i : I, ∑ j : I, z i * conj (z j)) =
      (∑ i : I, z i) * conj (∑ i : I, z i) := by
  rw [map_sum, sum_mul]
  simp only [mul_sum]

theorem bscalefilter_kernel {I : Type*} [Fintype I] (b c : I → ℂ) :
    (∑ i : I, ∑ j : I, b i * c j) = (∑ i : I, b i) * (∑ j : I, c j) := by
  rw [sum_mul]
  simp only [mul_sum]

theorem bscalefilter_major (d m : ℝ) (hd : 0 < d) (h : 2*m ≤ d) :
    1/(2*d) ≤ (1-m/d)/d := by
  field_simp
  linarith

theorem bscalefilter_cost (u v k t : ℝ) (hu : u ≠ 0) (hv : v ≠ 0)
    (ht : t ≠ 0) :
    u*v*k*(k^2*(u^2*(u/v)/t)/u^2) = u^2*k^3/t := by field_simp

theorem bscalefilter_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    73.64 < x+(x-d)/2-27 ∧ x+(x-d)/2-27 < x ∧
    (x+(x-d)/2-27)/4 < k+(x-d)/2-27 ∧
    p-l+(x-3*k)/2 < -0.10 ∧ p-l-k/2 < -0.10 ∧
    p-l+(x-d-27-k)/2 < -0.10 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bscalefilter_product
#print axioms B33.bscalefilter_square
#print axioms B33.bscalefilter_kernel
#print axioms B33.bscalefilter_major
#print axioms B33.bscalefilter_cost
#print axioms B33.bscalefilter_window
