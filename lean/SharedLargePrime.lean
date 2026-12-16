import Mathlib

namespace B33
open Finset

theorem sl_forced {z p m : ℕ} (hz : z.Prime) (hzm : z ∣ m) (hpm : p ∣ m)
    (h : m < z*p) (hm : 0 < m) : z ∣ p := by
  by_contra hn
  have hc : Nat.Coprime z p := hz.coprime_iff_not_dvd.mpr hn
  have hd : z*p ∣ m := hc.mul_dvd_of_dvd_of_dvd hzm hpm
  exact (not_le.mpr h) (Nat.le_of_dvd hm hd)

theorem sl_long {x y : ℝ} (hx : 0.51587 ≤ x ∧ x ≤ 0.5249)
    (hy : 0.56955 < y ∧ y < 0.5785) :
    1 < x+y ∧ 0 < y-x ∧ y-x < 0.06263 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sl_one {x g h : ℝ} (hx : x < 0.06263) (hg : 0.05255 < g)
    (hh : 0.05255 < h) : x < g+h := by linarith

theorem sl_two {g h : ℝ} (hh : g+h < 0.14805) :
    min g h < 0.074025 := by
  rcases le_total g h with H|H
  · rw [min_eq_left H]; linarith
  · rw [min_eq_right H]; linarith

theorem sl_three {g h k : ℝ} (hh : g+h+k < 0.21055) :
    min g (min h k) < 0.074025 := by
  rw [min_lt_iff, min_lt_iff]
  by_contra! h'
  linarith

theorem sl_forbidden {u v : ℝ} (hu : 0.05255 < u ∧ u < 0.06263)
    (hv : 0.05255 < v ∧ v < 0.074025) :
    0.08555 < u+v ∧ u+v < 0.1381 := by
  constructor <;> linarith

theorem sl_monotone {ι : Type*} (s t : Finset ι) (hst : s ⊆ t)
    (c : ι → ℝ) (hc : ∀ i ∈ t, 0 ≤ c i) (x : ℝ) :
    (∑ i ∈ s, max (c i*x) 0) ≤ max (∑ i ∈ t, c i*x) 0 := by
  have hs : ∀ i ∈ s, 0 ≤ c i := fun i hi => hc i (hst hi)
  rcases le_total x 0 with hx|hx
  · have he : (∑ i ∈ s, max (c i*x) 0) = 0 := by
      apply sum_eq_zero
      intro i hi
      exact max_eq_right (mul_nonpos_of_nonneg_of_nonpos (hs i hi) hx)
    rw [he]
    exact le_max_right _ _
  · have he : (∑ i ∈ s, max (c i*x) 0) = ∑ i ∈ s, c i*x := by
      apply sum_congr rfl
      intro i hi
      exact max_eq_left (mul_nonneg (hs i hi) hx)
    rw [he]
    exact (sum_le_sum_of_subset_of_nonneg hst (fun i hi _ =>
      mul_nonneg (hc i hi) hx)).trans (le_max_left _ _)

theorem sl_keep {P D H c Y E : ℝ} (hp : c*Y-E ≤ P)
    (hd : D ≤ (c/2)*Y) (hh : P-D ≤ H) : (c/2)*Y-E ≤ H := by linarith

theorem sl_clip {u v z : ℝ} (hz : 0 ≤ z ∧ z ≤ 1) :
    z*min u v ≤ min (z*u) (z*v) := by
  exact le_min (mul_le_mul_of_nonneg_left (min_le_left _ _) hz.1)
    (mul_le_mul_of_nonneg_left (min_le_right _ _) hz.1)

end B33

#print axioms B33.sl_forced
#print axioms B33.sl_long
#print axioms B33.sl_one
#print axioms B33.sl_two
#print axioms B33.sl_three
#print axioms B33.sl_forbidden
#print axioms B33.sl_monotone
#print axioms B33.sl_keep
#print axioms B33.sl_clip
