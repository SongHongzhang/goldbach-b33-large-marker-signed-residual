import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bprimecover_root (x y z w t c : ℤ)
    (hx : c ∣ x-t*y) (hz : c ∣ z-t*w) :
    c ∣ x*w-z*y := by
  have he : x*w-z*y=(x-t*y)*w-(z-t*w)*y := by ring
  rw [he]
  exact dvd_sub (dvd_mul_of_dvd_left hx _) (dvd_mul_of_dvd_left hz _)

theorem bprimecover_det (a b x y z w c : ℤ)
    (h : a*x^2-b*y^2=c) (g : a*z^2-b*w^2=c) :
    a*(x*w-z*y)*(x*w+z*y)=c*(w^2-y^2) := by
  calc
    _ = (a*x^2-b*y^2)*w^2-(a*z^2-b*w^2)*y^2 := by ring
    _ = _ := by rw [h, g]; ring

theorem bprimecover_gap (x y z w : ℤ)
    (hy : 0 < y) (hx : y ≤ x) (hz : w ≤ z)
    (hw : y ≤ w) (hm : w ≤ 2*y) :
    w^2-y^2 < x*w+z*y := by
  nlinarith [mul_le_mul_of_nonneg_right hx (show 0 ≤ w by linarith),
    mul_le_mul_of_nonneg_right hz hy.le, mul_le_mul_of_nonneg_left hm (show 0 ≤ w by linarith)]

theorem bprimecover_force (a d s c e : ℤ) (ha : 1 ≤ a) (hc : 0 < c)
    (he : 0 ≤ e) (hs : e < s) (hd : c ∣ d) (hm : a*|d| *s=c*e) :
    d = 0 := by
  by_contra h
  have h₁ : c ≤ |d| := by
    apply Int.le_of_dvd (abs_pos.mpr h)
    rcases le_total 0 d with h'|h'
    · rwa [abs_of_nonneg h']
    · rw [abs_of_nonpos h']
      exact dvd_neg.mpr hd
  have h₂ : c ≤ a*|d| := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right h₂ (he.trans hs.le)]

theorem bprimecover_center :
    (14.1:ℝ)+51-40-4.1=21 ∧ 2*4.1+22 > (27.1:ℝ) ∧
      4.1+23=(27.1:ℝ) := by norm_num

end B33

#print axioms B33.bprimecover_root
#print axioms B33.bprimecover_det
#print axioms B33.bprimecover_gap
#print axioms B33.bprimecover_force
#print axioms B33.bprimecover_center
