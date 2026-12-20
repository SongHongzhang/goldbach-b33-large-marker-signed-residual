import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem browdensity_collapse (a b h l q : ℤ)
    (hz : q ∣ a*l-b*h) (hu : |a*l-b*h| < q) : a*l=b*h := by
  by_contra hn
  have hq : q ≤ |a*l-b*h| := Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hn)) (by
    rcases le_total 0 (a*l-b*h) with h|h
    · rw [abs_of_nonneg h]
      exact hz
    · rw [abs_of_nonpos h]
      exact dvd_neg.mpr hz)
  exact (not_le.mpr hu) hq

theorem browdensity_energy {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i * b i^2)^2 ≤ (∑ i ∈ s, a i ^ 2) * (∑ i ∈ s, b i ^ 4) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s a (fun i => b i ^ 2)
  simpa only [← pow_mul] using h

theorem browdensity_fee (n t K J Z : ℝ) (ht : 0 ≤ t) (h : 4*K*Z ≤ J*t)
    (hn : n ≤ K*Z) (hj : 0 < J) :
    (J*t/2-n)^2/(8*J) ≥ K*Z*t/32 := by
  rw [ge_iff_le, le_div_iff₀ (by positivity : 0 < 8*J)]
  have h₁ : 0 ≤ J*t := by positivity
  have h₂ : 0 ≤ J*t/4-n := by linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr h) h₁, mul_nonneg h₂ h₁, sq_nonneg (J*t/4-n)]

theorem browdensity_window (x y t s a c g d k p l w v : ℝ)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (ht : t ≤ 112.0001)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hd : d=x+2*y-2*a-c-g-s) (hk : k=s+x+y-t)
    (hp : p=2*s-x-8*a-6*c-2*g) (hl : l=y-a-c-g)
    (hw : w=k-(x+l-d+p+0.1)/2) (hv : v=p+0.1-l-g+(x-d)/4-k/2) :
    3.944 < w ∧ 2*(v-w) < 1.35 ∧ w > (d+k-x)/2 := by
  constructor
  · linarith
  constructor <;> linarith

theorem browdensity_center :
    (40-(85+11-51+27.1)/2:ℝ)=3.95 ∧
    (2*(4.6-3.95):ℝ)=1.3 ∧ (85+11-27.1-1.3:ℝ)=67.6 := by norm_num

end B33

#print axioms B33.browdensity_collapse
#print axioms B33.browdensity_energy
#print axioms B33.browdensity_fee
#print axioms B33.browdensity_window
#print axioms B33.browdensity_center
