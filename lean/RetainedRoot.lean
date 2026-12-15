import Mathlib

namespace B33

theorem fourth_root_overshoot {u l : ℝ} (hl : 0 ≤ l) :
    max 0 (l+1/2-2*u)/4 - l/4 =
      max 0 (1/2-2*u)/4 - min l (max 0 (2*u-1/2))/4 := by
  rcases le_total (2*u) (1/2) with hu|hu
  · rw [max_eq_right (by linarith : 0 ≤ l+1/2-2*u),
      max_eq_right (by linarith : 0 ≤ 1/2-2*u),
      max_eq_left (by linarith : 2*u-1/2 ≤ 0),min_eq_right hl]
    ring
  · rw [max_eq_left (by linarith : 1/2-2*u ≤ 0),
      max_eq_right (by linarith : 0 ≤ 2*u-1/2)]
    rcases le_total l (2*u-1/2) with he|he
    · rw [max_eq_left (by linarith : l+1/2-2*u ≤ 0),min_eq_left he]
    · rw [max_eq_right (by linarith : 0 ≤ l+1/2-2*u),min_eq_right he]
      ring

theorem fourth_root_threshold {u h l : ℝ} (hu : u ≤ 17/64)
    (hh : h ≤ 0.2135) (hl : 0 ≤ l) (ht : u-h-0.000025 ≤ l) :
    min l (max 0 (2*u-1/2))/4 = max 0 (u-1/4)/2 := by
  have hs : max 0 (2*u-1/2) ≤ l := max_le hl (by linarith)
  rw [min_eq_right hs]
  by_cases hx : u ≤ 1/4
  · rw [max_eq_left (by linarith : 2*u-1/2 ≤ 0),
      max_eq_left (by linarith : u-1/4 ≤ 0)]
    ring
  · rw [max_eq_right (by linarith : 0 ≤ 2*u-1/2),
      max_eq_right (by linarith : 0 ≤ u-1/4)]
    ring

theorem fourth_root_large {u h l : ℝ} (hu : u ≤ 17/64)
    (hh : h ≤ 0.2135) (hl : 0 ≤ l) (ht : u-h-0.000025 ≤ l) :
    (1+h)/2+u+max 0 (u-1/4)/2-0.8203125
      -min l (max 0 (2*u-1/2))/4+max (-l) (h-u) ≤ -0.0000375 := by
  rw [fourth_root_threshold hu hh hl ht]
  rcases le_total (-l) (h-u) with he|he
  · rw [max_eq_right he]; linarith
  · rw [max_eq_left he]; linarith

theorem fourth_root_old {u h : ℝ} (hu : u ≤ 17/64)
    (hh : h ≤ 0.2135) :
    let E := (1+h)/2+u+max 0 (u-1/4)/2-0.8203125
    E-h/2 ≤ -3/64 ∧ E-25*h/64 ≤ -0.023 := by
  dsimp
  have : max 0 (u-1/4) ≤ 1/64 := max_le (by norm_num) (by linarith)
  constructor <;> linarith

theorem fourth_root_first {u h : ℝ} (hh : h ≤ 0.2135)
    (hc : 3*u+h ≤ 0.99985) :
    (h-1)/2+1.5*u+max 0 (1/4-u) ≤ -0.000075 := by
  rcases le_total 0 (1/4-u) with he|he
  · rw [max_eq_right he]; linarith
  · rw [max_eq_left he]; linarith

theorem fourth_root_second {u v : ℝ} (hv : 0 ≤ v)
    (hu : u ≤ 0.24995+v/4) :
    2*u-1/2-v/2+max 0 (1/4-u) ≤ -0.00005 := by
  rcases le_total 0 (1/4-u) with he|he
  · rw [max_eq_right he]; linarith
  · rw [max_eq_left he]; linarith

theorem fourth_root_special {h u : ℝ} (hh : h ≤ 0.2105)
    (hu : u ≤ 0.2631) : 3*u+h ≤ 0.99985 ∧ u ≤ 17/64 := by
  constructor <;> linarith

theorem fourth_root_test :
    let h : ℝ := 0.2105
    let u : ℝ := 0.2631
    (1+h)/2+u+max 0 (u-1/4)/2-0.8203125+h-u = 0.0019875 ∧
    1.5*h-0.8203125+1/2 = -0.0045625 := by
  norm_num

end B33

#print axioms B33.fourth_root_overshoot
#print axioms B33.fourth_root_threshold
#print axioms B33.fourth_root_large
#print axioms B33.fourth_root_old
#print axioms B33.fourth_root_first
#print axioms B33.fourth_root_second
#print axioms B33.fourth_root_special
#print axioms B33.fourth_root_test
