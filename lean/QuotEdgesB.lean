import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bquotedges_factors (A C g h r t s q n : ℤ)
    (he : A*(t-r)-C*g*h*r*t*s=q*n) :
    t ∣ A*r+q*n ∧ r ∣ A*t-q*n ∧ h ∣ A*(t-r)-q*n := by
  rw [← he]
  exact ⟨⟨A-C*g*h*r*s, by ring⟩, ⟨A+C*g*h*t*s, by ring⟩,
    ⟨C*g*r*t*s, by ring⟩⟩

theorem bquotedges_unit (q a n : ℤ) (ha : ¬q ∣ a) :
    a+q*n ≠ 0 ∧ a-q*n ≠ 0 := by
  constructor
  · intro he
    exact ha ⟨-n, by linarith⟩
  · intro he
    exact ha ⟨n, by linarith⟩

theorem bquotedges_group {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (d : ℝ) (h : (s.card:ℝ) ≤ d) :
    (∑ i ∈ s, x i)^2 ≤ d * ∑ i ∈ s, (x i)^2 := by
  have hc : (∑ i ∈ s, x i)^2 ≤ (s.card:ℝ) * ∑ i ∈ s, (x i)^2 := by
    simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
      sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) x
  exact hc.trans (mul_le_mul_of_nonneg_right h (by positivity))

theorem bquotedges_sum {ι : Type*} (s : Finset ι) (x y : ι → ℝ)
    (b e : ℝ) (hb : 0 ≤ b) (h : ∀ i ∈ s, x i ≤ b*y i)
    (hy : ∑ i ∈ s, y i ≤ e) : ∑ i ∈ s, x i ≤ b*e := by
  apply (sum_le_sum h).trans
  rw [← mul_sum]
  exact mul_le_mul_of_nonneg_left hy hb

theorem bquotedges_scale (e b v : ℝ) (he : e < -12.8)
    (hb : b < -1.199) (hv : v ≤ e+b) : v < -13.999 := by linarith

theorem bquotedges_center :
    (27.1-40:ℝ)+(2-6) = -16.9 ∧ (27.1+2-6:ℝ)=23.1 := by norm_num

end B33

#print axioms B33.bquotedges_factors
#print axioms B33.bquotedges_unit
#print axioms B33.bquotedges_group
#print axioms B33.bquotedges_sum
#print axioms B33.bquotedges_scale
#print axioms B33.bquotedges_center
