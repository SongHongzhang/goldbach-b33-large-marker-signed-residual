import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem blocalpairs_contract {ι : Type*} (s : Finset ι) (p a b : ι → ℝ) :
    (∑ i ∈ s, (p i*a i)*(p i*b i))^2 ≤
    (∑ i ∈ s, p i^2*a i^2)*(∑ i ∈ s, p i^2*b i^2) := by
  simpa only [mul_pow] using sum_mul_sq_le_sq_mul_sq s (fun i => p i*a i) (fun i => p i*b i)

theorem blocalpairs_match (e : ℝ) (he : 0 < e) :
    e^2*(1/e)*(1/e)=1 := by field_simp

theorem blocalpairs_norm (e w z : ℝ) (he : 0 < e)
    (hz : z ≤ 1/e^2) : (e*w)^2*z ≤ w^2 := by
  calc
    _ ≤ (e*w)^2*(1/e^2) := mul_le_mul_of_nonneg_left hz (sq_nonneg _)
    _ = _ := by field_simp

theorem blocalpairs_weight (p l d r k : ℝ) :
    (p+0.10-l-d+r) + (l+d-r-k) = p+0.10-k := by ring

theorem blocalpairs_powers (m b : ℝ) (hm : 2 ≤ m) (hb : 1 ≤ b) :
    1-b/2-(m-b)/m ≤ 0 ∧ 1-b/2-(m-b) ≤ 0 ∨ m < b := by
  by_cases hm' : m < b
  · exact Or.inr hm'
  left
  constructor
  · rw [sub_nonpos, le_div_iff₀ (by linarith : 0 < m)]
    nlinarith
  · linarith

theorem blocalpairs_center :
    12.9*2=(25.8:ℝ) ∧ 25.8-12=(13.8:ℝ) ∧
      20.1+(-33)=(-12.9:ℝ) ∧ 20.1-4=(16.1:ℝ) := by norm_num

end B33

#print axioms B33.blocalpairs_contract
#print axioms B33.blocalpairs_match
#print axioms B33.blocalpairs_norm
#print axioms B33.blocalpairs_weight
#print axioms B33.blocalpairs_powers
#print axioms B33.blocalpairs_center
