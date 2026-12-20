import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcarrylayers_max (r s : ℝ) (hr : 0 ≤ r) (hs : 0 ≤ s) :
    r*s ≤ (max r s)^2 := by
  rw [sq]
  exact mul_le_mul (le_max_left _ _) (le_max_right _ _) hs (hr.trans (le_max_left _ _))

theorem bcarrylayers_width (x y u t r s : ℝ) (hx : u ≤ r*x-s)
    (hy : r*y-s ≤ u+t) : r*(y-x) ≤ t := by linarith

theorem bcarrylayers_scale (N H K F L : ℝ)
    (h : L ≤ K*F) (hk : 0 ≤ K) :
    N^2*H^2*K*L+K*(N^2*H^2*K*F) ≤ 2*N^2*(H*K)^2*F := by
  have h₁ := mul_le_mul_of_nonneg_left h
    (mul_nonneg (mul_nonneg (sq_nonneg N) (sq_nonneg H)) hk)
  linarith

theorem bcarrylayers_window (s x y z a c g d k l p m v e : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : 112.0001 ≥ z)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g)
    (_hv : 1.199 < v) (_hr : 2*v ≤ d+k-x) (_hm : m=p+0.10-l-v)
    (he : e=max 0 (max (p+0.10+(x-d)/2-k)
      ((p+0.10-2*l-g+(p-l+0.10)+(x-d)/4-k/2-g)/2))) :
    e < 5.13 ∧ k-(m+(d+k-x)+e) > 10 ∧
      2*m+2*d+k-(m+(d+k-x)+e)-x=m+d-e := by
  have hvv : e < 5.13 := by
    rw [he, max_lt_iff, max_lt_iff]
    refine ⟨?_,?_,?_⟩ <;> linarith
  exact ⟨hvv,by linarith,by ring⟩

theorem bcarrylayers_center : (14.1:ℝ)+51-4.85=60.25 ∧
    2*14.1+2*51+40-24.95=(145.25:ℝ) := by norm_num

end B33

#print axioms B33.bcarrylayers_max
#print axioms B33.bcarrylayers_width
#print axioms B33.bcarrylayers_scale
#print axioms B33.bcarrylayers_window
#print axioms B33.bcarrylayers_center
