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

theorem bratioenergy_divisor (w z a b g k : ℤ)
    (h : w = g*a) (hh : z = g*b) (ht : k ≤ w)
    (hm : 0 ≤ g) (hb : b ≤ a) :
    k ≤ g*a ∧ z ≤ w := by
  constructor
  · exact ht.trans h.le
  · rw [h, hh]
    exact mul_le_mul_of_nonneg_left hb hm

theorem bratioenergy_cluster (w x d : ℤ) (h : d ∣ w) (hx : d ∣ x)
    (k l : ℤ) : d ∣ k^2*w-l^2*x :=
  dvd_sub (dvd_mul_of_dvd_right h _) (dvd_mul_of_dvd_right hx _)

theorem bratioenergy_edge {ι : Type*} (S : Finset ι) (a : ι → ℝ)
    (A : ι → ι → ℝ) (D : ℝ)
    (hn : ∀ i ∈ S, ∀ j ∈ S, 0 ≤ A i j)
    (hs : ∀ i ∈ S, ∀ j ∈ S, A i j = A j i)
    (hd : ∀ i ∈ S, ∑ j ∈ S, A i j ≤ D) :
    ∑ i ∈ S, ∑ j ∈ S, A i j*(a i*a j) ≤ D*∑ i ∈ S, (a i)^2 := by
  have h₁ : ∑ i ∈ S, ∑ j ∈ S, A i j*(a i)^2 ≤ D*∑ i ∈ S, (a i)^2 := by
    rw [mul_sum]
    refine sum_le_sum fun i hi => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hd i hi) (sq_nonneg _)
  have h₂ : ∑ i ∈ S, ∑ j ∈ S, A i j*(a j)^2 ≤ D*∑ i ∈ S, (a i)^2 := by
    rw [sum_comm]
    refine le_trans (le_of_eq ?_) h₁
    exact sum_congr rfl fun i hi => sum_congr rfl fun j hj => by rw [hs j hj i hi]
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < 2 by norm_num)
  rw [two_mul (D * _)]
  refine le_trans ?_ (add_le_add h₁ h₂)
  rw [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i hi => ?_
  rw [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun j hj => ?_
  nlinarith [mul_nonneg (hn i hi j hj) (sq_nonneg (a i-a j))]

theorem bratioenergy_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let r := d+k-x
    let a₀ := 3*k-x-2*l
    let b₀ := 2*l+t
    2*g < z₀ → 2.398 < r ∧ 4.796 < r-2*b₀ ∧
      3.597 < a₀ ∧ 4.796 < a₀-b₀ := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bratioenergy_balance (a b r s c u : ℝ)
    (ha : 3*s ≤ a) (hb : 4*s ≤ a-b)
    (hr : 2*s ≤ r) (hh : 4*s ≤ r-2*b)
    (hc : c = max 0 (s+b)) (hu : u = s+c) :
    c-r/2 ≤ -s ∧ b-c ≤ -s ∧ c-u ≤ -s ∧ (u-a)/2 ≤ -s := by
  rcases le_total 0 (s+b) with h|h
  · rw [max_eq_right h] at hc
    refine ⟨?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h] at hc
    refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bratioenergy_divisor
#print axioms B33.bratioenergy_cluster
#print axioms B33.bratioenergy_edge
#print axioms B33.bratioenergy_window
#print axioms B33.bratioenergy_balance
