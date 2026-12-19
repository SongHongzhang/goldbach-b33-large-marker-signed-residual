import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem borbitmellin_factor {G : Type*} [CommGroup G] [Fintype G]
    (g : G → ℂ) (u : G →* ℂ) (x z : G) :
    (∑ a : G, (∑ y : G, g (a/y) * g y * g (y/x) * g (a/y/z)) * u a) =
      (∑ y : G, g y * g (y/x) * u y) * (∑ t : G, g t * g (t/z) * u t) := by
  simp only [sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun y _ => ?_
  rw [mul_sum]
  refine Fintype.sum_equiv (Equiv.divRight y) _ _ fun a => ?_
  change _ = _ * (g (a/y) * g (a/y/z) * u (a/y))
  have h : u (a/y) * u y = u a := by rw [← map_mul, div_mul_cancel]
  calc
    _ = g (a/y) * g y * g (y/x) * g (a/y/z) * (u (a/y) * u y) := by rw [h]
    _ = _ := by ring

theorem borbitmellin_defect {G : Type*} [CommGroup G] [Fintype G] [DecidableEq G]
    (x : G) (d : ℝ) :
    (∑ y : G, (1 - if y = 1 then d else 0) * (1 - if y = x then d else 0)) =
      (Fintype.card G : ℝ) - 2*d + if x = 1 then d^2 else 0 := by
  have aux (y : G) : (1 - if y = 1 then d else 0) * (1 - if y = x then d else 0) =
      1 - (if y = 1 then d else 0) - (if y = x then d else 0) +
      if y = x then (if x = 1 then d^2 else 0) else 0 := by
    by_cases hy : y = x
    · subst y
      by_cases hx : x = 1 <;> simp [hx]; ring
    · simp [hy]
  simp only [aux, sum_add_distrib, sum_sub_distrib]
  simp
  ring

theorem borbitmellin_grid {G : Type*} [Fintype G] (c : G → ℝ) :
    (∑ x : G, ∑ z : G, (c x * c z)^2) = (∑ x : G, c x^2)^2 := by
  simp only [mul_pow]
  rw [sq (∑ x : G, c x^2), sum_mul]
  simp only [mul_sum]

theorem borbitmellin_mass (q n : ℝ) (hn : n ≠ 0) (hq : q ≠ 0) :
    (n^3/q^2)^2 * ((n-1/q)^4+1+(n-2)*q^2)/n/n =
    n^4/q^4*((n-1/q)^4+1+(n-2)*q^2) := by field_simp

theorem borbitmellin_variance (n m t : ℝ) (hn : n ≠ 0) :
    (m^2+t)/n - 2*(m/n)*m + n*(m/n)^2 = t/n := by
  field_simp
  ring

end B33

#print axioms B33.borbitmellin_factor
#print axioms B33.borbitmellin_defect
#print axioms B33.borbitmellin_grid
#print axioms B33.borbitmellin_mass
#print axioms B33.borbitmellin_variance
