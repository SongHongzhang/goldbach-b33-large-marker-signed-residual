import Mathlib

namespace B33
open Finset

/-- Freedom to select a different Vaughan parameter on each block. -/
theorem choose_vaughan {a q : ℝ} (hq : 7/16 ≤ q) (hq' : q ≤ 0.468)
    (ha : 5*a/2+q ≤ 1.9369) :
    let b := max 0.01 (a+q-1+0.0002)
    a ≤ 0.6 ∧ 0.01 ≤ b ∧ b ≤ 0.069 ∧ 4*b < 7/16 ∧
    3*a/2+b+1/16-1 ≤ -0.0004 ∧ q-b ≤ 1-a-0.0002 := by
  dsimp
  have h : a ≤ 0.6 := by linarith
  rcases le_total 0.01 (a+q-1+0.0002) with h₁|h₁
  · rw [max_eq_right h₁]
    refine ⟨h,h₁,?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h₁]
    refine ⟨h,le_rfl,?_,?_,?_,?_⟩ <;> linarith

theorem row_grouping {a q u v j : ℝ} (ha : a ≤ 0.6)
    (hline : a+11*q/4 ≤ 1.8434) (he : u+v = q) (hu : v ≤ u)
    (hv : q-v ≤ 1-a-0.0002) (hj : j ≤ 1/16) :
    let w := if u+j ≤ 1-a-0.0002 then u+j else u
    let h := a+q+j-1
    q/2+j ≤ w ∧ a+w-1 ≤ -0.0002 ∧
    2*h-w ≤ -0.0355 ∧ 2*h+q+j-w/2-a ≤ -0.00035 := by
  dsimp only
  split <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem above_product_example {p q : ℝ} (hp : 0.54 ≤ p) (hp' : p ≤ 0.55)
    (hq : 0.462 ≤ q) (hq' : q ≤ 0.468) :
    1 < p+q ∧ 5*p/2+q ≤ 1.9355 ∧ p+11*q/4 ≤ 1.84275 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

/-- Both signs can be paired along the same rows. -/
theorem matched_mass {ι : Type*} (s : Finset ι) (P N : ι → ℝ) :
    (∑ i ∈ s, P i) - (∑ i ∈ s, |P i - N i|) ≤
      ∑ i ∈ s, min (P i) (N i) := by
  rw [← sum_sub_distrib]
  refine sum_le_sum fun i _ => le_min ?_ ?_
  · exact sub_le_self _ (abs_nonneg _)
  · linarith [le_abs_self (P i - N i)]

end B33

#print axioms B33.choose_vaughan
#print axioms B33.row_grouping
#print axioms B33.above_product_example
#print axioms B33.matched_mass
