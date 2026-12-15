import Mathlib

namespace B33

theorem mm_jump {l d i m t : ℝ} (hm : m ≤ 1.0855)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (ht : 0.24995 ≤ t)
    (h : l+d+i < m+d+i-1+0.00005 ∨ t < l+d+i) :
    l < 0.08555 ∨ 0.12495 < l := by
  rcases h with h|h
  · left; linarith
  · right; linarith

theorem mm_small {a b : ℝ} (ha : a < 0.08555) (hb : b < 0.08555)
    (hh : a+b < 0.14805 ∨ 0.18745 < a+b) : a+b < 0.14805 := by
  rcases hh with hh|hh <;> linarith

theorem mm_x {l d i m t : ℝ} (hl : 0.12495 < l) (hl' : l < 0.14805)
    (hm : m ≤ 1.0855) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (ht : 0.24995 ≤ t)
    (h : l+d+i < m+d+i-1+0.00005 ∨ t < l+d+i)
    (hg : l+d < m+d+i-1+0.00005 ∨ t < l+d) :
    t < l+d+i ∧ t-0.21055 < i := by
  rcases h with h|h <;> rcases hg with hg|hg <;> constructor <;> linarith

theorem mm_y {l d i m t : ℝ} (hl : 0.18745 < l) (hm : m ≤ 1.0855)
    (hi : i ≤ 0.0625) (hd : d ≤ 0.0625) (ht : 0.24995 ≤ t)
    (h : l+d < m+d+i-1+0.00005 ∨ t < l+d)
    (hg : l+i < m+d+i-1+0.00005 ∨ t < l+i)
    (hf : l < m+d+i-1+0.00005 ∨ t < l) (hl' : l < 0.21055) :
    t-0.21055 < i ∧ t-0.0625 < l := by
  rcases h with h|h <;> rcases hg with hg|hg <;>
    rcases hf with hf|hf <;> constructor <;> linarith

theorem mm_cover {s x : ℝ} (hs : s < 0.08555) (hx : x < 0.14805)
    (hh : s+x < 0.21055 ∨ 0.24995 < s+x) : s+x < 0.21055 := by
  rcases hh with hh|hh <;> linarith

theorem mm_empty {y z w g : ℝ} (hy : 0.263066-0.0625 < y)
    (hz : 0.263066-0.0625 < z) (hw : 0.263066-0.0625 < w)
    (hg : 0 ≤ g) : 0.5785 < y+z+w+g := by linarith

theorem mm_double {s g t i d q : ℝ} (hs : s < 0.08555)
    (hg : g+2*t < q) (hq : q < 0.5785) (ht : 0.263066 < t)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) :
    s+g+i+d < t := by linarith

theorem mm_outer {s g w q i d : ℝ} (hs : s+g < 0.08555)
    (hw : 2*w ≤ q-g) (hq : q < 0.5785)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (hg : 0 ≤ g) :
    s+g+w+i+d < 0.4998 := by linarith

theorem mm_direction {k h : ℝ} (hh : h ≤ 0.2105) (hk : k < 0.4998) :
    (max k (h+k/2)-0.5)/2 < -0.0001 := by
  rcases le_total k (h+k/2) with h1|h1
  · rw [max_eq_right h1]; linarith
  · rw [max_eq_left h1]; linarith

end B33

#print axioms B33.mm_jump
#print axioms B33.mm_small
#print axioms B33.mm_x
#print axioms B33.mm_y
#print axioms B33.mm_cover
#print axioms B33.mm_empty
#print axioms B33.mm_double
#print axioms B33.mm_outer
#print axioms B33.mm_direction
