import Mathlib

namespace B33
open Finset

theorem sb_box {a r d e : ℝ} (ha : 0.57837 ≤ a ∧ a ≤ 0.57840)
    (hr : 0.50702 ≤ r ∧ r ≤ 0.50704)
    (hd : 0.00002 ≤ d ∧ d ≤ 0.00003) (he : 0 ≤ e ∧ e ≤ 0.00001) :
    0.06255 < a-r ∧ 0.00006 ≤ 1.0855-a-r ∧ 1.0855-a-r ≤ 0.00011 ∧
    max d e = d := by
  exact ⟨by linarith, by linarith, by linarith, max_eq_left (by linarith)⟩

theorem sb_window {x g d e G : ℝ} (hx : 0.14750 ≤ x ∧ x ≤ 0.14760)
    (hg : 0.0535 ≤ g ∧ g ≤ 0.0625)
    (hd : 0.00002 ≤ d ∧ d ≤ 0.00003) (he : 0 ≤ e ∧ e ≤ 0.00001)
    (hG : 0.00006 ≤ G ∧ G ≤ 0.00011) :
    0.1381+d+e+(G+d)/3+0.000004 < x ∧ x < 0.14805-G-max d e ∧
    0.05255 < g ∧ g < 0.08555-G ∧
    0.2006+max d e+(G+d)/3 < x+g ∧ x+g < 0.21055-G-d-e := by
  rw [max_eq_left (by linarith : e ≤ d)]
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem sb_large {x g a r : ℝ} (hx : 0.14750 ≤ x ∧ x ≤ 0.14760)
    (hg : 0.0535 ≤ g ∧ g ≤ 0.0625) (ha : 0.57837 ≤ a ∧ a ≤ 0.57840)
    (hr : 0.50702 ≤ r ∧ r ≤ 0.50704) :
    0.3594 < r-x ∧ r-x < 0.35955 ∧ 0.51587 ≤ a-g ∧ a-g ≤ 0.5249 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem sb_only {x g h : ℝ} (hx : 0.14750 ≤ x) (hg : x+g < 0.21055)
    (hh : x+h < 0.21055) : g < 0.06305 ∧ g+h < 0.1381 := by
  constructor <;> linarith

theorem sb_cost :
    (0.06305-0.05255 : ℝ)/0.05255 < 0.20 ∧
    (0.009 : ℝ)/(0.0625*0.5249) > 0.274 ∧
    (0.05 : ℝ)/0.367 + 0.20*0.05/0.304 + 0.20*0.073/0.367 < 0.21 := by
  norm_num

theorem sb_extract {u v w y t g : ℝ} (hv : v ≤ y) (hw : w ≤ t)
    (hg : g = u+v+w) : g-y-t ≤ u := by
  linarith

theorem sb_gap {g y t : ℝ} (hg : 0.274 ≤ g) (hy : y+t ≤ 0.21) :
    0.064 ≤ g-y-t := by linarith

theorem sb_positive {s k : ℝ} (hs : 0 < s) (hk : 0.064*s ≤ k) :
    0.016*s ≤ k/4 ∧ 0 < k := by
  constructor <;> linarith

end B33

#print axioms B33.sb_box
#print axioms B33.sb_window
#print axioms B33.sb_large
#print axioms B33.sb_only
#print axioms B33.sb_cost
#print axioms B33.sb_extract
#print axioms B33.sb_gap
#print axioms B33.sb_positive
