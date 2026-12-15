import Mathlib

namespace B33
open Finset

theorem pj_tilt {z v h u : ℝ} (hz : z < 0.0074625)
    (hv : 0.05260+4*z/3 ≤ v) (he : h = 0.2105-z)
    (hu : u ≤ 0.263105+z/3) (hpos : 0 ≤ z) :
    u < 17/64 ∧ 3*u+h ≤ 0.99985 ∧ u ≤ 0.24996+v/4 ∧
    2*u-1/2-v/2+max 0 (1/4-u) ≤ -0.00008 := by
  refine ⟨?_,?_,?_,?_⟩
  · linarith
  · linarith
  · linarith
  · rcases max_choice (0 : ℝ) (1/4-u) with h | h <;> rw [h] <;> linarith

theorem pj_x {d e g a b s : ℝ} (ha : a ≤ 0.000015)
    (hl : s+max (0.0625-d) (0.0625-e)+a+b < 0.21055-(g+d+e-a-b))
    (hh : 0.263105+(g+d+e-a-b)/3 < s+(0.0625-d)+(0.0625-e)) :
    0.1381+d+e+(g+d+e-b)/3 < s ∧ s < 0.14805-g-max d e := by
  refine ⟨by linarith, ?_⟩
  rcases max_choice d e with h|h <;> rw [h] <;>
    linarith [le_max_left (0.0625-d) (0.0625-e), le_max_right (0.0625-d) (0.0625-e)]

theorem pj_y {d e g a b s : ℝ} (ha : a ≤ 0.000015)
    (hl : s+a+b < 0.21055-(g+d+e-a-b))
    (hh : 0.263105+(g+d+e-a-b)/3 < s+min (0.0625-d) (0.0625-e)) :
    0.2006+max d e+(g+d+e-b)/3 < s ∧ s < 0.21055-g-d-e := by
  refine ⟨?_, by linarith⟩
  rcases max_choice d e with h|h <;> rw [h] <;>
    linarith [min_le_left (0.0625-d) (0.0625-e), min_le_right (0.0625-d) (0.0625-e)]

theorem pj_width (d e g b : ℝ) :
    0.14805-g-max d e-(0.1381+d+e+(g+d+e-b)/3) =
    0.21055-g-d-e-(0.2006+max d e+(g+d+e-b)/3) ∧
    3*(0.14805-g-max d e-(0.1381+d+e+(g+d+e-b)/3)) =
    0.02985-(3*max d e+4*d+4*e+4*g-b) := by
  constructor <;> ring

theorem pj_marginal {d e g b : ℝ} (hd : 0 ≤ d) (he : 0 ≤ e)
    (hg : 0 ≤ g) (hb : b ≤ e) (h : 3*max d e+4*d+4*e+4*g-b < 0.02985) :
    0.0582357 < 0.0625-d ∧ 0.057525 < 0.0625-e ∧
      g < 0.0074625 ∧ d+e < 0.00597 := by
  have h₁ := le_max_left d e
  have h₂ := le_max_right d e
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem pj_cross {m d e : ℝ} (hm : m ≤ 1/16)
    (hd : 0.0355 < d) (he : 0.0355 < e) : m < d+e := by linarith

end B33

#print axioms B33.pj_tilt
#print axioms B33.pj_x
#print axioms B33.pj_y
#print axioms B33.pj_width
#print axioms B33.pj_marginal
#print axioms B33.pj_cross
