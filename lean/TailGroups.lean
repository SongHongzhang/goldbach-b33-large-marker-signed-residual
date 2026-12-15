import Mathlib

namespace B33

theorem tg_wide {S d e g : ℝ} (hd : 0 ≤ d) (he : 0 ≤ e) (hg : 0 ≤ g)
    (lo : 0.1381+d+e+(g+d)/3 < S) (hi : S < 0.14805-g-max d e) :
    let u := S+1/16+max d e
    0.2006+d+e+max d e+(g+d)/3 < u ∧ u < 0.21055-g ∧
    S+1/8-d-e-u = 1/16-max d e-d-e ∧ 0.2006 < u := by
  dsimp
  have := le_max_left d e
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem tg_narrow {S d e g : ℝ} (hd : 0 ≤ d) (he : 0 ≤ e) (hg : 0 ≤ g)
    (lo : 0.2006+max d e+(g+d)/3 < S) (hi : S < 0.21055-g-d-e) :
    let u := S+d+e
    0.2006+d+e+max d e+(g+d)/3 < u ∧ u < 0.21055-g ∧
    S+1/16-max d e-u = 1/16-max d e-d-e ∧ 0.2006 < u := by
  dsimp
  have := le_max_left d e
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem tg_choice (d e : ℝ) :
    d+e+max (1/16-d) (1/16-e) = 1/16+max d e := by
  rcases le_total d e with h | h
  · rw [max_eq_right h, max_eq_left (by linarith : 1/16-e ≤ 1/16-d)]
    ring
  · rw [max_eq_left h, max_eq_right (by linarith : 1/16-d ≤ 1/16-e)]
    ring

theorem tg_outer {h u t z : ℝ} (hh : h ≤ 0.2105)
    (hu : 0.2006 ≤ u) (ht : 0.05255 ≤ t-z) :
    h-t-(u-z) ≤ -0.04265 := by
  linarith

theorem tg_inner {h u t z w : ℝ} (hw : 0.057525 ≤ w ∧ w ≤ 1/16) (hh : h ≤ 0.2105)
    (hl : 0.2006 ≤ u) (hu : u ≤ 0.21055) (ht : z ≤ t) (hz : 0.05255 ≤ z) :
    let v := u-z+w
    v ≤ 0.2205 ∧ h-t-v ≤ -0.047625 ∧ (1+h-t)/2+v-0.8203125 ≤ -0.0208375 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem tg_outer_length (h u x y : ℝ) (hxy : h = x+y+u-1) :
    h-u = x+y-1 := by
  linarith

theorem tg_complement {a b n k M I : ℝ} (hn : 0 < n) (hi : 0 < I)
    (hm : M = a*b*I) :
    k ≤ M/n ↔ k/I ≤ a*b/n := by
  rw [hm, div_le_div_iff₀ hi hn, le_div_iff₀ hn]

end B33
#print axioms B33.tg_wide
#print axioms B33.tg_narrow
#print axioms B33.tg_choice
#print axioms B33.tg_outer
#print axioms B33.tg_inner
#print axioms B33.tg_outer_length
#print axioms B33.tg_complement
