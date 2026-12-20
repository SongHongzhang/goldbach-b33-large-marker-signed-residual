import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bquotvariance_gap (a b c d : ℝ) (hc : 0 < c) (hd : 0 < d)
    (h : 1 ≤ |a*d-b*c|) : 1/(c*d) ≤ |a/c-b/d| := by
  rw [div_sub_div _ _ hc.ne' hd.ne', abs_div, abs_of_pos (mul_pos hc hd)]
  rw [mul_comm c b]
  exact div_le_div_of_nonneg_right h (by positivity)

theorem bquotvariance_tail (x m t : ℝ) (ht : 0 < t) (hm : m ≤ t)
    (hx : 2*t ≤ x) : t*x ≤ 2*(x-m)^2 := by
  have h₁ : 0 ≤ x-2*m := by linarith
  have h₂ : 0 < x := by linarith
  nlinarith [mul_nonneg h₂.le h₁, mul_nonneg h₂.le (sub_nonneg.mpr hx), sq_nonneg (x-2*m)]

theorem bquotvariance_small (H K N Q : ℝ) (hq : 0 < Q) :
    (H^2/Q)*(Q*N^2*K^2) = (N*H*K)^2 := by
  field_simp

theorem bquotvariance_large (H K N Q G : ℝ) (hg : 0 < G) :
    (Q*H^2/G)*(G*Q*N^2*K^2) = (Q*H*N*K)^2 := by
  field_simp

theorem bquotvariance_window (x k n : ℝ) (h : 2*n+15+k < x-0.1) :
    4*n+2*k < 2*x-30 := by linarith

theorem bquotvariance_center :
    (16.1+25.8-64/3 : ℝ)=617/30 ∧
    (20.1+25.8-64/3 : ℝ)=737/30 ∧
    (737/30+23.2-25.8-11-14.1 : ℝ)<0 ∧
    (40+(737/30-85)/2 : ℝ)<12.9 ∧
    (2*14.1+2*40-85:ℝ)=23.2 := by norm_num

end B33

#print axioms B33.bquotvariance_gap
#print axioms B33.bquotvariance_tail
#print axioms B33.bquotvariance_small
#print axioms B33.bquotvariance_large
#print axioms B33.bquotvariance_window
#print axioms B33.bquotvariance_center
