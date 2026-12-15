import Mathlib

namespace B33
open Finset

theorem mv_pair {ι : Type*} (s : Finset ι) (r : ι → ℝ) {C : ℝ}
    (h : ∀ i ∈ s, 0 ≤ r i ∧ r i ≤ C) :
    ∑ i ∈ s, (r i)^2 ≤ s.card * C^2 := by
  calc
    _ ≤ ∑ _ ∈ s, C^2 := sum_le_sum fun i hi => by
      obtain ⟨ha,hb⟩ := h i hi
      nlinarith
    _ = _ := by simp

theorem mv_dense {D T : ℝ} (hd : 0 < D) (ht : D ≤ T) :
    D^2*(1+T/D)^2 ≤ 4*D*T*(1+T/D) := by
  have hp : 0 ≤ 1+T/D := by
    have : 0 < T := by linarith
    positivity
  have h : D^2*(1+T/D) ≤ 4*D*T := by
    field_simp
    nlinarith
  rw [sq (1+T/D), ← mul_assoc]
  exact mul_le_mul_of_nonneg_right h hp

theorem mv_sparse {D T : ℝ} (hd : 0 < D) (ht : 0 ≤ T) (hl : T ≤ D) :
    (1+T/D)^2 ≤ 2*(1+T/D) := by
  have h : T/D ≤ 1 := (div_le_one hd).mpr hl
  have : 0 ≤ T/D := by positivity
  nlinarith

theorem mv_spectral {a y u t : ℝ} (hu : u ≤ 1/8) (ht : t ≤ 1/2) :
    a+y-1+u-(a+y-u)/2-t+max 0 ((y-a)/2)+7*(1-t)/128+
      max 0 ((1-t)/2-2*u)/4+max 0 (a+y-1+t-u) =
    (max a y+y)/2+u-0.8203125 - 151*t/128 + max 0 (a+y-1+t-u) := by
  rw [max_eq_right (show (0:ℝ) ≤ (1-t)/2-2*u by linarith)]
  simp only [max_def]
  split_ifs <;> linarith

theorem mv_cover {s a y u v t : ℝ} (hs : s ≤ 93/169)
    (ha : a ≤ s+1/16) (hy : y ≤ s+1/16) (hu : u ≤ 1/8) (hv : v ≤ 1/16)
    (hh : a+y-1-u ≤ 2*s-1) (ht : 0 < t) (hc : 2*s-1 < t) :
    a+y-1-u-t < 0 ∧ 2*(a+y-1)-y+v < -0.099 ∧
    (max a y+y)/2+u-0.8203125 - 151*t/128 + max 0 (a+y-1+t-u) < 0 := by
  refine ⟨by linarith,by linarith,?_⟩
  simp only [max_def]
  split_ifs <;> linarith

theorem mv_boundary (s : ℝ) :
    s+1/16+1/8-0.8203125 + (2*s-1) - 23*(2*s-1)/128 =
    (169*s-93)/64 := by ring

theorem mv_fourth {s c : ℝ} (hs : s ≤ 93/169) (hc : c ≤ 3/4) :
    (max c (2*(s+1/16))+c)/2 < 0.988 := by
  rw [max_def]
  split <;> linarith

theorem mv_ranges :
    2-2*(0.5234:ℝ) = 0.9532 ∧ 2-2*(93/169:ℝ) = 152/169 ∧
    1/3+(93/169:ℝ) < 0.884 := by norm_num

end B33

#print axioms B33.mv_pair
#print axioms B33.mv_dense
#print axioms B33.mv_sparse
#print axioms B33.mv_spectral
#print axioms B33.mv_cover
#print axioms B33.mv_boundary
#print axioms B33.mv_fourth
#print axioms B33.mv_ranges
