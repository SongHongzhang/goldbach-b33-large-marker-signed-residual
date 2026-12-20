import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bshiftbuckets_mod (q t x y z w : ℤ)
    (hx : q ∣ x-t*y) (hz : q ∣ z-t*w) : q ∣ x*w-z*y := by
  rw [show x*w-z*y=(x-t*y)*w-(z-t*w)*y by ring]
  exact dvd_sub (dvd_mul_of_dvd_left hx _) (dvd_mul_of_dvd_left hz _)

theorem bshiftbuckets_gap (q x y z w : ℝ) (hy : 0 < y) (hw : 0 < w)
    (h : q ≤ x*w-z*y) : q/(y*w) ≤ x/y-z/w := by
  rw [div_sub_div _ _ hy.ne' hw.ne']
  rw [mul_comm y z]
  exact div_le_div_of_nonneg_right h (mul_pos hy hw).le

theorem bshiftbuckets_count (a b u v k q : ℝ)
    (hb : 0 ≤ b) (hu : 0 ≤ u)
    (hq : 0 < q) (hx : k*a ≤ u) (hy' : b ≤ v) :
    k*(1+a*b/q) ≤ k+u*v/q := by
  have h : k*a*b ≤ u*v := mul_le_mul hx hy' hb hu
  rw [mul_add, mul_one, ← mul_div_assoc, ← mul_assoc]
  exact add_le_add (le_refl _) (div_le_div_of_nonneg_right h hq.le)

theorem bshiftbuckets_window (s x y z a c g d k m e : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hm : m < 15.93) (_he : e < 5.13) :
    m+d+k-x+e < m+2*d-x-0.7 ∧ m+d < x-14 := by
  constructor <;> linarith

theorem bshiftbuckets_center :
    (14.1:ℝ)+2*51-85=31.1 ∧ (14.1:ℝ)+6+4.1=24.2 ∧
      (40:ℝ)-24.2=15.8 := by norm_num

end B33

#print axioms B33.bshiftbuckets_mod
#print axioms B33.bshiftbuckets_gap
#print axioms B33.bshiftbuckets_count
#print axioms B33.bshiftbuckets_window
#print axioms B33.bshiftbuckets_center
