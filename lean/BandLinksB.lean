import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bbandlinks_trim {ι : Type*} (s : Finset ι) (w l : ι → ℝ)
    (g m : ℝ) (hm : 0 < m)
    (hh : ∀ i ∈ s, m ≤ l i ∧ g*w i ≤ 1) :
    (g*m)*(∑ i ∈ s, l i*w i) ≤ ∑ i ∈ s, (l i)^2 := by
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  obtain ⟨h₁,h₂⟩ := hh i hi
  have he : m*(g*w i) ≤ l i := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left he (hm.le.trans h₁)]

theorem bbandlinks_pairs {ι : Type*} (s : Finset ι) (l : ι → ℝ)
    (P : ι → ι → ℝ) (a : ℝ)
    (h : ∀ i ∈ s, ∀ j ∈ s, a^2*P i j ≤ (l i*l j)^2) :
    a^2*(∑ i ∈ s, ∑ j ∈ s, P i j) ≤ (∑ i ∈ s, (l i)^2)^2 := by
  rw [sq (∑ i ∈ s, (l i)^2), sum_mul, mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [mul_sum, mul_sum]
  refine sum_le_sum fun j hj => ?_
  rw [← mul_pow]
  exact h i hi j hj

theorem bbandlinks_schur (a b d e x y z t : ℝ)
    (h : z^2 ≤ d*e*(a*x)*(b*y)) (ha : d*e*a*b ≤ t^2)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (ht : 0 ≤ t) :
    2*z ≤ t*(x+y) := by
  have h₁ := mul_le_mul_of_nonneg_right ha (mul_nonneg hx hy)
  have h₂ : (2*z)^2 ≤ (t*(x+y))^2 := by
    nlinarith [sq_nonneg (t*(x-y))]
  nlinarith [mul_nonneg ht (add_nonneg hx hy)]

theorem bbandlinks_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let z₀ := 2*(p-l+0.10)+(x-d)/2-k
    p+0.10-k+z₀-2*g+2*1.75 < -0.14 := by
  dsimp
  linarith

theorem bbandlinks_center :
    (14.1:ℝ)+9.2+2*1.75=26.8 ∧ (9.2:ℝ)+2*1.75=12.7 := by norm_num

end B33

#print axioms B33.bbandlinks_trim
#print axioms B33.bbandlinks_pairs
#print axioms B33.bbandlinks_schur
#print axioms B33.bbandlinks_window
#print axioms B33.bbandlinks_center
