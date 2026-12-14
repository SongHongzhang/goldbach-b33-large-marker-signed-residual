import Mathlib

namespace B33
open Finset

/-- Cauchy along fibers of a factor of the modulus, retaining the signs. -/
theorem fiber_shift {ι κ : Type*} [DecidableEq κ]
    (S : Finset ι) (R : Finset κ) (r : ι → κ) (f : κ → ℝ) (g : ι → ℝ)
    (hr : ∀ i ∈ S, r i ∈ R) :
    (∑ i ∈ S, f (r i) * g i)^2 ≤ (∑ a ∈ R, f a ^ 2) *
      ∑ i ∈ S, ∑ j ∈ S, if r i = r j then g i * g j else 0 := by
  let v := fun a => ∑ i ∈ S, if r i = a then g i else 0
  have hs : (∑ a ∈ R, f a * v a) = ∑ i ∈ S, f (r i) * g i := by
    simp only [v, mul_sum, mul_ite, mul_zero]
    rw [sum_comm]
    exact sum_congr rfl fun i hi => by simp [hr i hi]
  have he : (∑ a ∈ R, v a ^ 2) =
      ∑ i ∈ S, ∑ j ∈ S, if r i = r j then g i * g j else 0 := by
    simp only [v, sq, sum_mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun i hi => ?_
    rw [sum_comm]
    refine sum_congr rfl fun j hj => ?_
    simp [ite_mul, hr j hj, eq_comm (a := r j)]
  rw [← hs, ← he]
  exact sum_mul_sq_le_sq_mul_sq R f v

/-- Four slope-intercept pairs in a nondegenerate local correlation. -/
theorem four_affine {K : Type*} [Field K] {a b h : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) (hh : h ≠ 0) :
    [(a,(0:K)),(b,0),(a,a*h),(b,b*h)].Nodup := by
  simp [hab, Ne.symm hab, mul_ne_zero ha hh, mul_ne_zero hb hh, eq_comm (a := (0:K))]

/-- The product in Selberg's identity after extracting d=e*r. -/
theorem selberg_product (e r z u v t : ℤ) :
    (e*r*u) * (r*v) * (e*z) * t = (e*r)^2 * (u*v*z*t) := by
  ring

/-- In base-n logs, dividing the dual length by d²/e costs at most
    the factor e after restoring the Selberg coefficient. -/
theorem selberg_loss {b a c y l : ℝ}
    (hb : 0 ≤ b) (ha : 0 ≤ a) (hc : c ≤ b) :
    let w := a - 3*b/2
    w ≤ a ∧ w + (y-(l+a-2*b))/4 ≤ a+(y-l)/4 ∧
    w - (y-c)/8 ≤ a-y/8 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem dual_budget {p s d y : ℝ}
    (hp : p ≤ 61/100) (hs : s ≤ 1109/10000)
    (hd : d ≤ 205/1000) (hy : y ≤ 442/1000) (hy' : 38/100 ≤ y) :
    let e := 3*p/2 + s - 1
    let m := 2*p + s - 1
    e - s/2 ≤ -29/1000 ∧ e + (d-m)/4 ≤ -5/1000 ∧
    e + (y/2-m)/4 ≤ -15/10000 ∧ e - y/8 ≤ -21/1000 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.fiber_shift
#print axioms B33.four_affine
#print axioms B33.selberg_product
#print axioms B33.selberg_loss
#print axioms B33.dual_budget
