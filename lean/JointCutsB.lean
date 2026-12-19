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

theorem bjointcuts_cut (x m c : ℝ) (hm : 0 < m) (hc : 2 ≤ c)
    (hh : c*m ≤ x) : c*m*x ≤ 4*(x-m)^2 := by
  have hp : 2*m ≤ c*m := by nlinarith
  have ht : 0 ≤ x := by linarith
  nlinarith [mul_le_mul_of_nonneg_right hh ht, mul_nonneg
    (show 0 ≤ x-2*m by linarith) (show 0 ≤ 3*x-2*m by linarith)]

theorem bjointcuts_pairs {ι : Type*} (S : Finset ι) (x : ι → ℝ)
    (n : ℝ) (hn : 0 ≤ n)
    (he : ∑ i ∈ S, ∑ j ∈ S, (x i*x j)^2 ≤ n^2) :
    (∑ i ∈ S, (x i)^2) ≤ n := by
  have hh : (∑ i ∈ S, (x i)^2)^2 ≤ n^2 := by
    rw [sq, sum_mul]
    simpa only [mul_pow, mul_sum] using he
  nlinarith

theorem bjointcuts_degree {ι : Type*} (S : Finset ι) (a : ι → ℝ)
    (t : ℝ) (ht : 0 < t) (hh : ∀ i ∈ S, t ≤ a i) :
    t*(∑ i ∈ S, a i) ≤ ∑ i ∈ S, (a i)^2 := by
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [sq]
  exact mul_le_mul_of_nonneg_right (hh i hi) (ht.le.trans (hh i hi))

theorem bjointcuts_scale (h k l q : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q) :
    k*h^2/q / ((h*k/q)^2*(k/l)^2) = q*l^2/k^3 := by field_simp

theorem bjointcuts_window (s x y z a c g d k l p : ℝ)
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
    2*g < z₀ → 0.70 < r ∧ 1.4 < r-b₀ ∧
      2.8 < a₀ ∧ 4.20 < a₀-2*b₀ ∧ 2*d > x := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bjointcuts_balance (a b r s c u : ℝ)
    (ha : 4*s ≤ a) (hb : 6*s ≤ a-2*b)
    (hr : s ≤ r) (hh : 2*s ≤ r-b)
    (hc : c = max 0 (s+b)) (hu : u = 2*(s+c)) :
    c ≤ r-s ∧ b-c ≤ -s ∧ c-u/2 ≤ -s ∧ (u-a)/2 ≤ -s := by
  rcases le_total 0 (s+b) with h|h
  · rw [max_eq_right h] at hc
    refine ⟨?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h] at hc
    refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bjointcuts_cut
#print axioms B33.bjointcuts_pairs
#print axioms B33.bjointcuts_degree
#print axioms B33.bjointcuts_scale
#print axioms B33.bjointcuts_window
#print axioms B33.bjointcuts_balance
