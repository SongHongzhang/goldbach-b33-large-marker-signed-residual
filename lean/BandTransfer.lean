import Mathlib

namespace B33
open Finset

theorem bt_cap {b e ε : ℝ} (he : e ≤ 0.0051) (hb : b ≤ e + ε) (hp : 0 ≤ ε) :
    0 ≤ b - min b e ∧ b - min b e ≤ ε ∧ min b e ≤ 0.0051 := by
  have := min_le_right b e
  constructor
  · exact sub_nonneg.mpr (min_le_left b e)
  constructor
  · rcases le_total b e with h|h
    · rw [min_eq_left h]; linarith
    · rw [min_eq_right h]; linarith
  · linarith

theorem bt_first {m v z : ℝ} (hm : m ≤ 0.0625) (hv : v ≥ m + 0.00005)
    (hw : m > min 0.26560 (min ((0.99985-(0.2105-z))/3) (0.24995+v/4)) -
        (0.21055-z)) :
    m > 0.05255 + 4*z/3 ∧ z < 0.0074625 := by
  have h : m > 0.05255 + 4*z/3 := by
    rw [gt_iff_lt, sub_lt_iff_lt_add, min_lt_iff, min_lt_iff] at hw
    rcases hw with h|h|h <;> linarith
  exact ⟨h, by linarith⟩

theorem bt_second {m v z : ℝ} (hm : m ≤ 0.0625) (hv : v ≥ m + 0.00005)
    (h : m > 0.05255 + 4*z/3) :
    0.263105 + z/3 < 0.26560 ∧ 0.263105 + z/3 < 0.24996 + v/4 ∧
    3*(0.263105 + z/3)+(0.2105-z) ≤ 0.99985 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bt_lift {u h v δ r : ℝ} (hh : h ≤ 0.2105) (hl : h + 0.00005 ≤ u)
    (hu : u ≤ 0.26560) (hc : 3*u+h ≤ 0.99985) (hs : u ≤ 0.24996+v/4)
    (hd : δ ≤ 0.000001) (hr : 0 ≤ r ∧ r ≤ δ) :
    h+δ ≤ 0.210501 ∧ h+δ+0.000049 ≤ u+r ∧ u+r < 17/64 ∧
    3*(u+r)+(h+δ) ≤ 0.999854 ∧ u+r ≤ 0.24996125+(v-δ)/4 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bt_saved {u h v q : ℝ} (hh : h ≤ 0.210501) (hl : h + 0.000049 ≤ u)
    (hc : 3*u+h ≤ 0.999854) (hs : u ≤ 0.24996125+v/4)
    (hv : v > 0.05823) (hq : 0 ≤ q ∧ q ≤ 0.00001) :
    let w := u-q
    h+0.00003 ≤ w ∧ (h-1)/2+1.5*w+max (1/4-w) 0 ≤ -0.000073 ∧
    2*w-1/2-v/2+max (1/4-w) 0 ≤ -0.0000775 := by
  dsimp
  rcases le_total (1/4-(u-q)) 0 with h'|h'
  · rw [max_eq_right h']; refine ⟨?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h']; refine ⟨?_,?_,?_⟩ <;> linarith

theorem bt_cut {d e G t : ℝ} (hd : 0 ≤ d)
    (h : G+d+e-t ≥ G+d-0.000003) :
    0.2631+(G+d)/3+0.000004 ≤ 0.263105+(G+d+e-t)/3 ∧
    d ≤ max d e ∧ max d 0 ≤ max d e := by
  rw [max_eq_left hd]
  exact ⟨by linarith, le_max_left _ _, le_max_left _ _⟩

theorem bt_witness {G R : ℝ} (hg : 0.079 ≤ G ∧ G ≤ 0.080)
    (hr : 0.14295 ≤ R ∧ R ≤ 0.14790) :
    0.21055 < G+R ∧ G+R < 0.2631 := by
  constructor <;> linarith

theorem bt_split (c p z co po : ℝ) :
    z*(c-co) - (1-z)*(p-po) = c - (1-z)*(p+c) - z*co + (1-z)*po := by
  ring

end B33

#print axioms B33.bt_cap
#print axioms B33.bt_first
#print axioms B33.bt_second
#print axioms B33.bt_lift
#print axioms B33.bt_saved
#print axioms B33.bt_cut
#print axioms B33.bt_witness
#print axioms B33.bt_split
