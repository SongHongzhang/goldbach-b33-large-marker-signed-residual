import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bsmoothlift_support (x y r : ℤ) (hx : -2*r < x ∧ x < 2*r)
    (hy : -r < y ∧ y < r) : -3*r < x+y ∧ x+y < 3*r := by omega

theorem bsmoothlift_mass {ι : Type*} (s : Finset ι) (g : ι → ℝ) (h : ι → ι → ℝ)
    (he : ∀ j ∈ s, ∑ i ∈ s, h i j = 0) :
    ∑ i ∈ s, ∑ j ∈ s, g j * h i j = 0 := by
  rw [sum_comm]
  exact sum_eq_zero fun j hj => by rw [← mul_sum, he j hj, mul_zero]

theorem bsmoothlift_rigidity (h l w v i j : ℤ) (hij : i*l=j*h) (hi : i ≠ 0)
    (hc : i^2*w=j^2*v) : h^2*w=l^2*v := by
  apply mul_left_cancel₀ (pow_ne_zero 2 hi)
  calc
    _ = h^2*(i^2*w) := by ring
    _ = h^2*(j^2*v) := by rw [hc]
    _ = (j*h)^2*v := by ring
    _ = _ := by rw [← hij]; ring

theorem bsmoothlift_tail (z l : ℝ) (hz : 0 < z) (hl : 0 < l) :
    (l/(l*z))^4*(l*z)/l = 1/z^3 := by field_simp

theorem bsmoothlift_range (k d x l r : ℝ) (hk : k ≤ 40.02) (hd : d ≤ 54)
    (hx : 84.99 ≤ x) (hl : l ≤ 11) (hr : r ≤ 6.01) :
    d+l+6 < x ∧ k+2*(l+6) < x ∧ 18 > l+r/2 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bsmoothlift_center : 3*6=18 ∧ (40:ℝ)+2*(11+6)=74 ∧
    (51:ℝ)+11+6=68 ∧ 11+2-18=(-5:ℝ) := by norm_num

end B33

#print axioms B33.bsmoothlift_support
#print axioms B33.bsmoothlift_mass
#print axioms B33.bsmoothlift_rigidity
#print axioms B33.bsmoothlift_tail
#print axioms B33.bsmoothlift_range
#print axioms B33.bsmoothlift_center
