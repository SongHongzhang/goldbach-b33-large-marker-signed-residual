import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bphasemass_two {ι : Type*} (S : Finset ι) (n a : ι → ℝ)
    (D : ℝ) (h : ∀ i ∈ S, |a i| ≤ D) :
    (∑ i ∈ S, n i*(a i)^2)^2 ≤
      (∑ i ∈ S, (n i)^2) * (D^2 * ∑ i ∈ S, (a i)^2) := by
  apply (sum_mul_sq_le_sq_mul_sq S n (fun i => (a i)^2)).trans
  apply mul_le_mul_of_nonneg_left _ (sum_nonneg fun i _ => sq_nonneg (n i))
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  have ht := pow_le_pow_left₀ (abs_nonneg (a i)) (h i hi) 2
  rw [sq_abs] at ht
  rw [sq ((a i)^2)]
  exact mul_le_mul_of_nonneg_right ht (sq_nonneg _)

theorem bphasemass_collision {ι : Type*} (S : Finset ι) (n : ι → ℝ)
    (h : ∀ i ∈ S, 1 ≤ n i) :
    ∑ i ∈ S, (n i)^2 ≤ (∑ i ∈ S, n i)^2 := by
  rw [sq (∑ i ∈ S, n i), sum_mul]
  refine sum_le_sum fun i hi => ?_
  rw [sq]
  have hp : ∀ j ∈ S, 0 ≤ n j := fun j hj => le_trans zero_le_one (h j hj)
  exact mul_le_mul_of_nonneg_left (single_le_sum hp hi) (hp i hi)

theorem bphasemass_ratio (h k l q : ℝ) (hh : 0 < h) (hk : 0 < k)
    (hl : 0 < l) (hq : 0 < q) :
    (k^4/(q*l))*(h/l)^2*(q*h)/(h*k)^4 = 1/(h*l^3) := by field_simp

theorem bphasemass_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := k+l-p-0.10
    2*g < z₀ → j-k < -5.05 ∧ j/2+t < -5.05 ∧
      j/2-(d+3*l)/4 < -5.05 ∧ j/2-(d+2*l)/4 < -2.4 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bphasemass_center (k d l t : ℝ)
    (hk : k = 40) (hd : d = 51) (hl : l = 11) (ht : t = -23) :
    k/2+t = -3 ∧ k/2-(d+3*l)/4 = -1 ∧
    23.9/2-(d+3*l)/4 = -9.05 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bphasemass_two
#print axioms B33.bphasemass_collision
#print axioms B33.bphasemass_ratio
#print axioms B33.bphasemass_window
#print axioms B33.bphasemass_center
