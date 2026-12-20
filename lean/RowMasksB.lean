import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem browmask_lift (h v a n k : ℤ) (eq : h*v=a+n*k) (ha : ¬n ∣ a) :
    a+n*k ≠ 0 ∧ h ∣ a+n*k := by
  constructor
  · intro e
    apply ha
    exact ⟨-k, by linarith⟩
  · exact ⟨v, eq.symm⟩

theorem browmask_rate (K M H f : ℝ) (hk : 0 < K) (hm : 0 < M) (hh : 0 < H) :
    (M/K)*(K^2*(1+H/(M*f)))/(H*K) = M/H+1/f := by
  by_cases hf : f = 0
  · subst f
    simp
    field_simp
  · field_simp

theorem browmask_centered (masked cross whole : ℝ)
    (h : 0 ≤ masked - 2*cross + whole) (c : ℝ)
    (h' : masked ≤ cross+c) : masked ≤ whole + 2*c := by
  linarith

theorem browmask_sum {ι : Type*} (s : Finset ι) (X Y V : ι → ℝ) (n L : ℝ)
    (h : ∀ i ∈ s, X i ≤ Y i + 2*(n/L)*V i) :
    ∑ i ∈ s, X i ≤ (∑ i ∈ s, Y i) + 2*(n/L)*∑ i ∈ s, V i := by
  rw [mul_sum, ← sum_add_distrib]
  exact sum_le_sum h

theorem browmask_price (H K Q L f : ℝ) (hq : 0 < Q) (hl : 0 < L) :
    K*(H*K*f)/L/Q=(H*K/Q)*(K/L)*f := by
  field_simp

theorem browmask_center :
    (85+11-27.1-max 4.6 2 : ℝ)=64.3 ∧
    (51-27.1 : ℝ)>4.6 ∧ (27.1-11-2 : ℝ)=14.1 := by norm_num

end B33

#print axioms B33.browmask_lift
#print axioms B33.browmask_rate
#print axioms B33.browmask_centered
#print axioms B33.browmask_sum
#print axioms B33.browmask_price
#print axioms B33.browmask_center
