import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bpositionblocks_cs {ι : Type*} (S : Finset ι) (x y : ι → ℝ) :
    (∑ i ∈ S, x i*y i)^2 ≤ (∑ i ∈ S,(x i)^2)*(∑ i ∈ S,(y i)^2) :=
  sum_mul_sq_le_sq_mul_sq S x y

theorem bpositionblocks_adjust (l u v e : ℝ) (hl : 0 < l) (hu : 0 < u) (hv : 0 < v)
    (he : 0 ≤ e) (z : ℝ) (hz : l*(1+e/(u*v)) ≤ z)
    (hv1 : 1 ≤ v) : (u+e)/z ≤ u*v/l := by
  have hd : 0 < z := lt_of_lt_of_le (by positivity) hz
  rw [div_le_div_iff₀ hd hl]
  calc
    _ ≤ (u*v+e)*l := by gcongr; nlinarith
    _ = u*v*(l*(1+e/(u*v))) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left hz (by positivity)

theorem bpositionblocks_total {ι : Type*} (S : Finset ι) (e : ι → ℝ) (w : ℝ)
    (h : ∑ i ∈ S, e i^2 ≤ S.card*w^2) :
    (∑ i ∈ S, e i)^2 ≤ (S.card*w)^2 := by
  have hh := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) e
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at hh
  exact hh.trans (by rw [mul_pow, sq (S.card:ℝ), mul_assoc]; gcongr)

theorem bpositionblocks_scale (a b d : ℝ) (hd : 0 < d) (h : a ≤ b*d) : a/d ≤ b :=
  (div_le_iff₀ hd).mpr h

theorem bpositionblocks_range (r b d : ℝ) (hr : 2.398 < r) (hb : 4.796 < r-2*b)
    (hd : d ≤ r/2) : 1.199 < r-d-max 0 (b/2) := by
  rcases le_total 0 (b/2) with h|h
  · rw [max_eq_right h]; linarith
  · rw [max_eq_left h]; linarith

theorem bpositionblocks_center :
    6-2-max 0 ((-1:ℝ)/2)=4 ∧ 11+2-6-40=(-33:ℝ) ∧
      -33+12.9+4=(-16.1:ℝ) ∧ 11+4=(15:ℝ) := by norm_num

end B33

#print axioms B33.bpositionblocks_cs
#print axioms B33.bpositionblocks_adjust
#print axioms B33.bpositionblocks_total
#print axioms B33.bpositionblocks_scale
#print axioms B33.bpositionblocks_range
#print axioms B33.bpositionblocks_center
