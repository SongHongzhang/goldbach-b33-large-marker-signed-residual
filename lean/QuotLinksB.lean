import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bquotlinks_fresh (x a b d : ℝ) (hp : 0 < a*b*d)
    (h : x ≤ 1/(a*b*d)) : x*a*b*d ≤ 1 := by
  have ht := (le_div_iff₀ hp).mp h
  linarith

theorem bquotlinks_slice (x d p : ℝ) (hx : 0 ≤ x) (hd : 0 ≤ d)
    (hp : p ≤ 1) (h : x*d ≤ 1) : x*d*p ≤ 1 := by
  exact (mul_le_of_le_one_right (by positivity) hp).trans h

theorem bquotlinks_moment {ι : Type*} (s : Finset ι) (w x : ι → ℝ)
    (c : ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hx : ∀ i ∈ s, x i ≤ c) :
    ∑ i ∈ s, w i*x i ≤ (∑ i ∈ s, w i)*c := by
  rw [sum_mul]
  exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hx i hi) (hw i hi)

theorem bquotlinks_palette (a b d : ℕ) (ha : a < d) (hb : b < d) :
    a+b < 2*d-1 := by omega

theorem bquotlinks_center :
    (14.1+6:ℝ)=20.1 ∧ (20.1-2*12.9-4+9.7:ℝ)=0 ∧
    (4-4:ℝ)=0 ∧ (9.7-12.9:ℝ)<0 ∧ (9.7-4:ℝ)=5.7 := by norm_num

end B33

#print axioms B33.bquotlinks_fresh
#print axioms B33.bquotlinks_slice
#print axioms B33.bquotlinks_moment
#print axioms B33.bquotlinks_palette
#print axioms B33.bquotlinks_center
