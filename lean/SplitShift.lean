import Mathlib

namespace B33

theorem prefix_cut {x t : ℝ} (hx : 0 ≤ x) (ht : 0 ≤ t)
    (h : x < 1/48) (g : t < 1/48) (h' : 1/48 ≤ x+t) :
    1/48 ≤ x+t ∧ x+t < 1/24 ∧ 0 ≤ x+t := by
  exact ⟨h', by linarith, add_nonneg hx ht⟩

theorem prefix_sides {j d : ℝ} (hj : j ≤ 1/16) (hd : 1/48 ≤ d)
    (hi : d ≤ j) :
    (d ≤ 1/32 → j-d ≤ 1/24) ∧ (1/32 < d → j-d < 1/32) ∧
    0 ≤ j-d := by
  refine ⟨fun _ => ?_, fun _ => ?_, sub_nonneg.mpr hi⟩ <;> linarith

theorem split_shift_scale {P W A B N c d : ℝ} (hp : 0 < P) (hw : 0 < W)
    (ha : 0 < A) (hb : 0 < B) (hn : 0 < N) (hc : 0 < c) (hd : 0 < d) :
    let r := A^2/c
    let s := B^2/d
    let H := P*W*A*B/N
    let M := W*s/P
    let Z := N*H*A*B/(c*d)
    M*Z = (W*s)^2*r ∧ r*M/W^2 = (A*B)^2/(P*W*c*d) ∧
      M/(r*s) = W/(P*A)*(c/A) := by
  dsimp only
  constructor
  · field_simp
  constructor <;> field_simp

theorem split_shift_budget {x y a b t : ℝ}
    (hx : x ≤ 0.5725) (hy : y ≤ 0.5725) (ha : a ≤ 1/16)
    (hb : b ≤ 1/32) (hp : x-a ≤ 0.510) (hw : y-b ≤ 0.510+t) :
    let h := x+y-1
    let u := a+b
    h-u ≤ 0.020+t ∧ 2*h-y+b ≤ -0.25125 ∧
    2*h+u-(x+y-u)/2+max 0 (y-x)/2+7/64*(1+h+u) ≤ -0.00638671875 := by
  dsimp only
  refine ⟨by linarith, by linarith, ?_⟩
  rcases max_choice (0:ℝ) (y-x) with e | e <;> rw [e] <;> linarith

theorem split_shift_edges :
    (0.020+1/24:ℝ) = 37/600 ∧
    (103/32*(0.5725+1/16)-2:ℝ) = 0.04390625 ∧
    (0.510+1/24-1/16:ℝ) = 587/1200 := by norm_num

#print axioms prefix_cut
#print axioms prefix_sides
#print axioms split_shift_scale
#print axioms split_shift_budget
#print axioms split_shift_edges
end B33
