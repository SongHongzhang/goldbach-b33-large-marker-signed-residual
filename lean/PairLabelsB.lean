import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bpairlabels_average {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (k : ℕ) (y : ℝ) (hy : 0 ≤ y) (h : ∀ i ∈ s, y ≤ x i) :
    (s.card:ℝ)*y^k ≤ ∑ i ∈ s, (x i)^k := by
  rw [← nsmul_eq_mul,← sum_const]
  exact sum_le_sum fun i hi => pow_le_pow_left₀ hy (h i hi) k

theorem bpairlabels_dual (x y : ℝ) (k : ℕ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x*y^k ≤ x^(k+1)+y^(k+1) := by
  rcases le_total x y with h|h
  · exact (mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ y^k)).trans
      (by rw [← pow_succ']; exact le_add_of_nonneg_left (by positivity))
  · exact (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hy h k) hx).trans
      (by rw [← pow_succ']; exact le_add_of_nonneg_right (by positivity))

theorem bpairlabels_trace {ι : Type*} (s : Finset ι) (x y : ι → ℝ)
    (k : ℕ) (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i) :
    (∑ i ∈ s, x i*(y i)^k) ≤
       (∑ i ∈ s, (x i)^(k+1)) + ∑ i ∈ s, (y i)^(k+1) := by
  rw [← sum_add_distrib]
  exact sum_le_sum fun i hi => bpairlabels_dual _ _ k (hx i hi) (hy i hi)

theorem bpairlabels_gain (m : ℝ) (hm : 2 < m) :
    1/m-1/(2*(m-1))=(m-2)/(2*m*(m-1)) ∧
    0 < (m-2)/(2*m*(m-1)) := by
  have hm' : 0 < m := by linarith
  have h1 : 0 < m-1 := by linarith
  have h2 : 0 < m-2 := by linarith
  constructor
  · field_simp
    ring
  · positivity

theorem bpairlabels_window :
    (85+11-2*27.1:ℝ)=41.8 ∧ (40+(41.8-96)/2:ℝ)=12.9 := by norm_num

end B33

#print axioms B33.bpairlabels_average
#print axioms B33.bpairlabels_dual
#print axioms B33.bpairlabels_trace
#print axioms B33.bpairlabels_gain
#print axioms B33.bpairlabels_window
