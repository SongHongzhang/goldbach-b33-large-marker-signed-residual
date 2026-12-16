import Mathlib

namespace B33

theorem cs_low {c x : ℝ} (hc : c < 6/7) (hx : x ≤ 5/7) :
    x+c/3 < 1 ∧ x/2+3*c/4 < 1 ∧ 7*c/6 < 1 ∧ x/5+c < 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem cs_short {c x : ℝ} (hc : c < 6/7) (hx : x ≤ 2*c/3) :
    c < 1 ∧ x+c/2 < 1 := by constructor <;> linarith

theorem cs_high {c x l : ℝ} (hc : c < 6/7)
    (hx : 5/7 ≤ x) (hx' : x ≤ 35/48) (hl : x+l ≤ 1) :
    3*l ≤ 6/7 ∧ c+1/7 < 1 ∧ x+1/7 < 1 ∧ 6/7+c/2-2/7 < 1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem cs_off {W R H B : ℝ} (hw : 0 < W) (hb : 0 < B)
    (hr : 0 ≤ R) (hw' : B ≤ W) (h : R*W^3 ≤ H) : W*R ≤ H/B^2 := by
  rw [le_div_iff₀ (pow_pos hb 2)]
  calc
    _ ≤ W*R*W^2 := by gcongr
    _ = R*W^3 := by ring
    _ ≤ _ := h

theorem cs_burgess (r c g : ℝ) (hr : 0 < r) :
    35/48+(13/48)*(1-2/r)+2*g/r+(c-g)*(r+1)/(2*r^2) =
    1-((13/12-c-3*g)*r-(c-g))/(2*r^2) := by
  field_simp
  ring

theorem cs_diagonal {r c g x l : ℝ} (hr : 4 ≤ r) (hx : x ≤ 35/48)
    (hl : x+l ≤ 1) (h : c-g < (13/12-c-3*g)*r) :
    x+l*(1-2/r)+2*g/r+(c-g)*(r+1)/(2*r^2) < 1 := by
  have hr' : 0 < r := by linarith
  have ht : 0 ≤ 1-2/r := by
    rw [sub_nonneg, div_le_iff₀ hr']
    linarith
  have h1 := mul_le_mul_of_nonneg_right (show l ≤ 1-x by linarith) ht
  have h2 := mul_le_mul_of_nonneg_right hx (show 0 ≤ 2/r by positivity)
  have h3 := cs_burgess r c g hr'
  have h4 := div_pos (sub_pos.mpr h) (show 0 < 2*r^2 by positivity)
  linarith

theorem cs_sample : (13/12:ℝ)-6/7-3*(19/252) = 0 ∧
    (6/7:ℝ) < (13/12-6/7)*4 := by norm_num

end B33
#print axioms B33.cs_low
#print axioms B33.cs_short
#print axioms B33.cs_high
#print axioms B33.cs_off
#print axioms B33.cs_burgess
#print axioms B33.cs_diagonal
#print axioms B33.cs_sample
