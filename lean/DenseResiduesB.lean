import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bdenseresidues_exact (a c r t v : ℤ)
    (h : a*(t-r)=c*r*t*v) : t ∣ a*r := by
  refine ⟨a-c*r*v, ?_⟩
  linarith

theorem bdenseresidues_count {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (e : ℝ) (he : 0 < e) (h : ∀ i ∈ s, 1/e ≤ x i) :
    (s.card:ℝ) ≤ e*∑ i ∈ s, x i := by
  rw [mul_sum]
  calc
    _ = ∑ _i ∈ s, (1:ℝ) := by simp
    _ ≤ _ := sum_le_sum fun i hi => by
      rw [mul_comm]
      exact (div_le_iff₀ he).mp (h i hi)

theorem bdenseresidues_swap (f a b d : ℝ) (hf : 0 ≤ f)
    (ha : a ≤ b*d) : f*a ≤ f*b*d := by
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left ha hf

theorem bdenseresidues_cost (K M R T : ℝ) (hk : 0 < K) (hm : 0 < M)
    (hr : 0 < R) : M/K*(K^2*(R*T/M))/(R*K)=T := by
  field_simp

theorem bdenseresidues_center :
    (85+11-27.1-4.6:ℝ)=64.3 ∧ (64.3-41.8:ℝ)=22.5 ∧
    (85+11-27.1:ℝ)=68.9 := by norm_num

end B33

#print axioms B33.bdenseresidues_exact
#print axioms B33.bdenseresidues_count
#print axioms B33.bdenseresidues_swap
#print axioms B33.bdenseresidues_cost
#print axioms B33.bdenseresidues_center
