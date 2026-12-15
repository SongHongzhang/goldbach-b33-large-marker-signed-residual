import Mathlib

namespace B33
noncomputable def piCost (r i u : ℝ) : ℝ :=
  r+i+u+max 0 (u-1/4)/2-0.8203125

theorem pi_upper {r i u : ℝ} (hr : r ≤ 0.511475) (hi : i ≤ 1/16) (hu : 2*u ≤ r) :
    piCost r i u ≤ 0.01226875 := by
  unfold piCost
  rw [max_def]
  split <;> linarith

theorem pi_endpoint :
    piCost 0.511475 (1/16) 0.2557375 = 0.01226875 ∧
    0.9883674 < (1:ℝ)-0.01226875*128/135 ∧
    (1:ℝ)-0.01226875*128/135 < 0.9883675 := by
  norm_num [piCost]

theorem pi_error {a y r i u t : ℝ} (ha : a ≤ r+i) (hy : y ≤ r+i)
    (ht : 0 ≤ t) :
    a+y-1 + u -(a+y-u)/2-t+max 0 ((y-a)/2)+(1-t)*7/128+
    max 0 ((1-t)/2-2*u)/4 ≤ piCost r i u - 135*t/128 := by
  unfold piCost
  simp only [max_def]
  split_ifs <;> linarith

theorem pi_short {a y u t : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ 0.573975)
    (hu : 0.24995 ≤ u) (ht : 0 ≤ t) (ht' : t ≤ 0.023) :
    a+y-1-u-t ≤ -0.102 ∧ 2*(a+y-1)-y ≤ -0.278075 ∧
    a+y-1+t-u ≤ -0.079 := by
  refine ⟨?_,?_,?_⟩
  all_goals linarith

theorem pi_local {r i u : ℝ} (hu : 1/4 ≤ u) :
    piCost r i u = 0.01226875 - 7/4*(0.511475-r) - (1/16-i) - 3/4*(r-2*u) := by
  unfold piCost
  rw [max_eq_right (sub_nonneg.mpr hu)]
  ring

theorem pi_band {r i u : ℝ} (hu : 2*u ≤ r) (hi : i ≤ 0.05023125)
    (hr : r ≤ 0.511475) : piCost r i u ≤ 0 := by
  unfold piCost
  rw [max_def]
  split <;> linarith

theorem pi_gap {r i u t : ℝ} (hr : r ≤ 0.511475) (hi : i ≤ 1/16)
    (hu : 2*u ≤ r) (ht : 0.01226875*128/135 < t) :
    piCost r i u - 135*t/128 < 0 := by linarith [pi_upper hr hi hu]

end B33

#print axioms B33.pi_upper
#print axioms B33.pi_endpoint
#print axioms B33.pi_error
#print axioms B33.pi_short
#print axioms B33.pi_local
#print axioms B33.pi_band
#print axioms B33.pi_gap
