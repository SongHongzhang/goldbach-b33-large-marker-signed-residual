import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace B33

open Finset

theorem bbasetrim_expand (h l a x r z y : ℤ) :
    a*((x-r)*l*z-(x-z)*h*r)-y*h*l*r*x*z =
    (a*(x-r)*z)*l-(a*(x-z)*r)*h-(y*r*x*z)*h*l := by ring

theorem bbasetrim_factor (h l A C D : ℤ) (e : A*l-C*h-D*h*l=0) :
    (D*h-A)*(D*l+C) = -A*C := by
  linear_combination -D * e

theorem bbasetrim_tail {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (t : ℝ) (h : ∀ i ∈ s, t ≤ x i) (ht : 0 ≤ t) :
    t * (∑ i ∈ s, x i) ≤ ∑ i ∈ s, (x i)^2 := by
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [sq]
  exact mul_le_mul_of_nonneg_right (h i hi) (ht.trans (h i hi))

theorem bbasetrim_moment (Q N H K : ℝ) (hq : 0 < Q) :
    H^2/Q*(Q*N^2*K^2+N^4*K^4) =
      N^2*H^2*K^2*(1+N^2*K^2/Q) := by
  field_simp

theorem bbasetrim_charge (H K Q L N d e C : ℝ)
    (hh : 0 < H) (hk : 0 < K) (hq : 0 < Q) (hl : 0 < L)
    (hn : 0 < N) :
    N/K*(H^2*K^3*d*C)/(Q^2*L)*e^2/((N*H*K/Q)^2) =
    e^2*d*C/(L*N) := by
  field_simp

theorem bbasetrim_sample (p b t : ℝ) (hp : 0 < p) (hb : 0 < b)
    (h : t ≤ p*b) : t*p*b ≤ (p*b)^2 := by
  rw [sq, mul_assoc t]
  exact mul_le_mul_of_nonneg_right h (by positivity)

theorem bbasetrim_center :
    (2*14.1+2*40-85:ℝ)=23.2 ∧
    (64/3+193/12-2*12.9:ℝ)=697/60 ∧
    (23.2+697/60+193/12-2*12.9-11-14.1:ℝ) = 0 ∧
    (697/60:ℝ)<14.1 ∧ (697/60:ℝ)<17 ∧ (697/60:ℝ)<16.1 ∧
    (40+(193/12-85)/2:ℝ)<12.9 := by norm_num

end B33

#print axioms B33.bbasetrim_expand
#print axioms B33.bbasetrim_factor
#print axioms B33.bbasetrim_tail
#print axioms B33.bbasetrim_moment
#print axioms B33.bbasetrim_charge
#print axioms B33.bbasetrim_sample
#print axioms B33.bbasetrim_center
