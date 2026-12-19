import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Coprime.Basic

namespace B33

open Finset

theorem bphaseframe_ends {ι κ : Type*} (S : Finset ι) (a : ι → ℝ)
    (left right : ι → κ) (z : κ → ℝ) (D : ℝ)
    (ha : ∀ i ∈ S, 0 ≤ a i)
    (hl : ∑ i ∈ S, a i*(z (left i))^2 ≤ D)
    (hr : ∑ i ∈ S, a i*(z (right i))^2 ≤ D) :
    ∑ i ∈ S, a i*(z (left i)*z (right i)) ≤ D := by
  have hb : 2 * ∑ i ∈ S, a i*(z (left i)*z (right i)) ≤ D+D := by
    rw [mul_sum]
    refine le_trans ?_ (add_le_add hl hr)
    rw [← sum_add_distrib]
    refine sum_le_sum fun i hi => ?_
    nlinarith [mul_nonneg (ha i hi) (sq_nonneg (z (left i) - z (right i)))]
  linarith

theorem bphaseframe_nozero (m h j : ℤ) (hu : IsCoprime m h)
    (hj : ¬ m ∣ j) : ¬ m ∣ j*h := by
  intro hd
  apply hj
  rcases hu with ⟨a,b,hab⟩
  obtain ⟨c,hc⟩ := hd
  refine ⟨a*j+b*c,?_⟩
  calc
    j = (a*m+b*h)*j := by rw [hab, one_mul]
    _ = m*(a*j+b*c) := by linear_combination b*hc

theorem bphaseframe_tail (L J H m : ℝ) (hL : 0 < L) (hm : 0 < m)
    (_hH : 0 < H) (hj : L ≤ J) (hh : H*L ≤ m) :
    (L/J^2)^2*J*(1+H*J/m) ≤ 2/L := by
  have hp : 0 < J := hL.trans_le hj
  have a := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hL.le hj 3) hm.le
  have b := mul_le_mul_of_nonneg_right hh (show 0 ≤ L^2*J by positivity)
  have c := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hL.le hj 2)
    (show 0 ≤ m*J by positivity)
  field_simp
  nlinarith

theorem bphaseframe_projection {ι κ : Type*} (S : Finset ι) (J : Finset κ)
    (a : ι → κ → ℝ) (q : ℝ) (h : ∀ j ∈ J, ∑ i ∈ S, (a i j)^2 ≤ q) :
    ∑ i ∈ S, ∑ j ∈ J, (a i j)^2 ≤ (J.card : ℝ)*q := by
  rw [sum_comm]
  simpa using (sum_le_sum h)

theorem bphaseframe_cost (H K L g r q : ℝ) (hH : 0 < H) (hK : 0 < K)
    (hL : 0 < L) (hg : 0 < g) (hq : 0 < q) :
    (g*r*H*K^2/(q*L^2))*q/(H*K^2)/g = r/L^2 := by field_simp

theorem bphaseframe_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := g-z₀+d+2*k-x-2*l
    2*g < z₀ → 14.74 < j ∧ j < d ∧ d+l < x+l ∧
      2*k-x-l < g-z₀ ∧ t-g+j+2*t = -2*p-0.20 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bphaseframe_ends
#print axioms B33.bphaseframe_nozero
#print axioms B33.bphaseframe_tail
#print axioms B33.bphaseframe_projection
#print axioms B33.bphaseframe_cost
#print axioms B33.bphaseframe_window
