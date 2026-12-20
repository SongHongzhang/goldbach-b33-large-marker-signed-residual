import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bpacketsieve_prune {ι : Type*} (S : Finset ι) (f : ι → ℝ)
    (n : ℝ) (h : ∀ i ∈ S, n ≤ 4*f i) :
    (S.card:ℝ)*n ≤ 4*∑ i ∈ S, f i := by
  rw [mul_sum, ← nsmul_eq_mul, ← sum_const]
  exact sum_le_sum h

theorem bpacketsieve_cross (f a b c t u : ℝ)
    (hf : 0 ≤ f) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hu : u ≤ a*f^2+c*f+t) (hu' : u ≤ b+t)
    (v : ℝ) (hv : 0 ≤ v) (hh : v^2 = a*b) :
    u ≤ (v+c)*f+t := by
  rcases le_total (a*f) v with h|h
  · nlinarith
  rcases ha.eq_or_lt with h₀|h₀
  · nlinarith
  have h₁ : b ≤ v*f := by
    apply le_of_mul_le_mul_left _ h₀
    nlinarith [mul_le_mul_of_nonneg_left h hv]
  nlinarith

theorem bpacketsieve_diag {ι : Type*} (S : Finset ι) (t y : ι → ℝ)
    (C N : ℝ) (h : ∀ i ∈ S, N*(y i)^2 ≤ C*t i) :
    N*(∑ i ∈ S, (y i)^2) ≤ C*∑ i ∈ S, t i := by
  rw [mul_sum, mul_sum]
  exact sum_le_sum h

theorem bpacketsieve_density (m d k x e y : ℝ)
    (hy : y ≤ m+2*(d+k)-x-(d+k)-(m+(d+k-x)+e)) :
    y ≤ -e := by linarith

theorem bpacketsieve_center :
    (14.1:ℝ)+6+(27.1-22+4.6)/2=24.95 ∧ (51:ℝ)-24.95=26.05 ∧
    (40:ℝ)-24.95=15.05 ∧ (27.1:ℝ)-23 < 4.85 := by norm_num

end B33

#print axioms B33.bpacketsieve_prune
#print axioms B33.bpacketsieve_cross
#print axioms B33.bpacketsieve_diag
#print axioms B33.bpacketsieve_density
#print axioms B33.bpacketsieve_center
