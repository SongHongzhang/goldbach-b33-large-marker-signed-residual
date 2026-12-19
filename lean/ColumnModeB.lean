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

theorem bcolumnmode_pair {ι : Type*} (S : Finset ι) (x : ι → ℂ) :
    (∑ i ∈ S, x i) * (∑ j ∈ S, star (x j)) =
      ∑ i ∈ S, ∑ j ∈ S, x i * star (x j) := by
  rw [sum_mul]
  simp only [mul_sum]

theorem bcolumnmode_product {ι : Type*} (S : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ S, (a i*b i)^2) ≤ (∑ i ∈ S, (a i)^2)*(∑ i ∈ S, (b i)^2) := by
  rw [sum_mul]
  refine sum_le_sum fun i hi => ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left (single_le_sum (f := fun j => (b j)^2)
    (fun j _ => sq_nonneg (b j)) hi) (sq_nonneg _)

theorem bcolumnmode_cross {ι κ : Type*} (S : Finset ι) (T : Finset κ)
    (a : ι → ℝ) (b : κ → ℝ) (z : ι → κ → ℝ) :
    (∑ i ∈ S, ∑ j ∈ T, (a i * b j) * z i j)^2 ≤
    ((∑ i ∈ S, (a i)^2) * (∑ j ∈ T, (b j)^2)) * (∑ i ∈ S, ∑ j ∈ T, (z i j)^2) := by
  have h := sum_mul_sq_le_sq_mul_sq (S ×ˢ T) (fun p => a p.1*b p.2) (fun p => z p.1 p.2)
  simp only [sum_product, mul_pow, ← mul_sum, ← sum_mul] at h
  exact h

theorem bcolumnmode_scale (m h j : ℝ) (hm : 0 < m) (hh : 0 < h) (hj : 0 < j) :
    (h*j*(1+h*j/m))*m/(h*j)^2 = 1 + m/(h*j) := by
  field_simp
  ring

theorem bcolumnmode_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2
    let z₀ := 2*(p-l+0.10)+t-k
    let r := g-z₀+2*k-2*l
    2*g < z₀ → 2.76+k-l+t < r ∧ 2.76+k/2+3*t/2 < r ∧
      r+(t-k-g)-2*k = -2*p-0.20 ∧ d < x := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bcolumnmode_pair
#print axioms B33.bcolumnmode_cross
#print axioms B33.bcolumnmode_product
#print axioms B33.bcolumnmode_scale
#print axioms B33.bcolumnmode_window
