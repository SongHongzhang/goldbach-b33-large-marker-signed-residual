import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bdegreetrim_degree {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    (t m : ℝ) (ht : 0 < t) (hw : ∀ i ∈ s, t ≤ w i)
    (hs : ∑ i ∈ s, w i ≤ m) : (s.card:ℝ) ≤ m/t := by
  apply (le_div_iff₀ ht).mpr
  calc
    _ = ∑ _i ∈ s, t := by simp
    _ ≤ ∑ i ∈ s, w i := sum_le_sum hw
    _ ≤ m := hs

theorem bdegreetrim_charge (H K Q L N d e C b : ℝ)
    (hh : 0 < H) (hk : 0 < K) (hq : 0 < Q) (hl : 0 < L)
    (hn : 0 < N) (hb : 0 < b) :
    N/K*(H^2*K^3*d*C)/(Q^2*L)*e^2/((N*H*K/Q)^2*b) =
    e^2*d*C/(L*N*b) := by
  field_simp

theorem bdegreetrim_cut (b p T E W n : ℝ)
    (hp : 0 < p) (hw : 0 < W)
    (ht : T*E ≤ W*p^2) (hn : n*(b*p^2*W) ≤ 2*T*E) :
    n*b ≤ 2 := by
  apply le_of_mul_le_mul_right _ (show 0 < p^2*W by positivity)
  linarith

theorem bdegreetrim_sample (b p W t : ℝ)
    (hb : 0 < b) (h : t ≤ b*p^2*W) :
    b*t ≤ (b*p)^2*W := by
  calc
    _ ≤ b*(b*p^2*W) := mul_le_mul_of_nonneg_left h hb.le
    _ = _ := by ring

theorem bdegreetrim_center :
    (23.7+23.2-25.8-11-14.1+4:ℝ)=0 ∧
    (23.7-67/15:ℝ)<20.1 ∧ (23.7-67/15:ℝ)<2*16.1 ∧
    (40+(23.7-85)/2:ℝ)<12.9 ∧
    (737/30-23.7:ℝ)=13/15 := by norm_num

end B33

#print axioms B33.bdegreetrim_degree
#print axioms B33.bdegreetrim_charge
#print axioms B33.bdegreetrim_cut
#print axioms B33.bdegreetrim_sample
#print axioms B33.bdegreetrim_center
