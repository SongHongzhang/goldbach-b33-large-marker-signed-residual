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

theorem browcells_heavy (n d z : ℝ) (hd : 0 ≤ d) (hn : 2*d ≤ n)
    (hz : n ≤ d + |z|) : n*d ≤ 2*z^2 := by
  have hz' : d ≤ |z| := by linarith
  calc
    n*d ≤ (2*|z|)*|z| :=
      mul_le_mul (by linarith) hz' hd (by positivity)
    _ = _ := by rw [mul_assoc, ← sq, sq_abs]

theorem browcells_count {ι : Type*} (S : Finset ι) (n z : ι → ℝ)
    (d : ℝ) (hd : 0 ≤ d) (hn : ∀ i ∈ S, 2*d ≤ n i)
    (hz : ∀ i ∈ S, n i ≤ d + |z i|) :
    (∑ i ∈ S, n i)*d ≤ 2 * ∑ i ∈ S, (z i)^2 := by
  rw [sum_mul, mul_sum]
  exact sum_le_sum (fun i hi => browcells_heavy _ _ _ hd (hn i hi) (hz i hi))

theorem browcells_lift (m t v h k c : ℤ)
    (he : t*k-v*h=m*c) (hl : -m < t*k-v*h) (hu : t*k-v*h < m) :
    t*k=v*h := by
  by_cases hc : c = 0
  · rw [hc, mul_zero] at he
    linarith
  have hm : 0 < m := by linarith
  rcases lt_or_gt_of_ne hc with h | h
  · have h' : c ≤ -1 := by omega
    nlinarith [mul_le_mul_of_nonneg_left h' hm.le]
  · have h' : 1 ≤ c := by omega
    nlinarith [mul_le_mul_of_nonneg_left h' hm.le]

theorem browcells_degree (h g l r t : ℝ) (hh : 0 < h) (hg : 0 < g) (hl : 0 < l) :
    (1/g)*(h*g^2*r/l)/h*(t/g)/l = t*r/l^2 := by field_simp

theorem browcells_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let w := -z₀-5.5-g
    2*g < z₀ →
    x+2*l-d-2*k-w < g-z₀ ∧ 2*k-x-l < g-z₀ ∧
    d+l-w < x ∧ x+w > 0 ∧ d+w-l > 0 ∧
    x-3*k < t-g ∧ t-z₀-2*l = -2*p-0.20 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.browcells_heavy
#print axioms B33.browcells_count
#print axioms B33.browcells_lift
#print axioms B33.browcells_degree
#print axioms B33.browcells_window
