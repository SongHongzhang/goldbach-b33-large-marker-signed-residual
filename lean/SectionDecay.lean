import Mathlib

namespace B33
open Finset

theorem sd_two {s a g r : ℝ} (hs : 0.1381 < s ∧ s < 0.14805)
    (ha : a = 0.05255) (hg : g ≤ 0.08555) (hr : 0.507 < r) :
    a < s-g ∧ g < s-a ∧ 2*s < r := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sd_pair {x y r : ℝ} (h : x < y) (hr : 2*y < r) :
    x*(r-x) < y*(r-y) := by
  nlinarith [mul_pos (sub_pos.mpr h) (show 0 < r-x-y by linarith)]

theorem sd_three {x y z l r : ℝ}
    (hx : l < x+y) (hy : l < x+z) (hz : l < y+z)
    (hr : x+y+z < r) :
    x < r-l ∧ y < r-l ∧ z < r-l ∧ 1.5*l < x+y+z := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem sd_room {G d e : ℝ} (hg : 0 ≤ G) (hd : 0 ≤ d) (he : 0 ≤ e) :
    let l := 0.1381+d+e+(G+d)/3+0.000004
    let r := 0.21055-G-d-e
    r-l < 0.08555-G ∧ 2*(r-l) < 0.14805-G-max d e ∧ r-1.5*l < 0.0034 := by
  dsimp
  rcases le_total d e with h|h
  · rw [max_eq_right h]; refine ⟨?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h]; refine ⟨?_,?_,?_⟩ <;> linarith

theorem sd_rates :
    (0.2006 : ℝ)*0.29645/(0.21055*0.310875) > 0.90 ∧
    (0.05255 : ℝ)*0.29645/(0.08555*0.310875) > 0.58 ∧
    (90 : ℝ)*0.00995 < 0.90 ∧ (90 : ℝ)*0.0034 < 0.58 ∧
    (0.25 : ℝ)*0.5/0.484 + 0.75*0.073/0.4215 + 0.75*0.05/0.359 +
      0.125*0.5*0.073/0.335 + 0.5*0.073^2/(2*0.273) < 0.512 ∧
    (90 : ℝ)*0.229 > 27*(0.229+0.512) := by
  norm_num

theorem sd_keep {d m f g : ℝ} (hd : 0 ≤ d) (hm : 0 ≤ m)
    (hf : f ≤ (0.229+0.512)*m) (h : 90*d*(0.229*m) ≤ f-g) :
    g ≤ (1-27*d)*f := by
  nlinarith [mul_le_mul_of_nonneg_left hf hd, mul_nonneg hd hm]

theorem sd_ratio {e d f g : ℝ} (he : 0.0574 < 1/16-e)
    (hd : 0 ≤ d) (hp : 0 < 1/16-e-d) (hf : 0 ≤ f) (hg : g ≤ (1-27*d)*f) :
    g/(1/16-e-d) ≤ f/(1/16-e) := by
  rw [div_le_div_iff₀ hp (by linarith)]
  calc
    _ ≤ (1-27*d)*f*(1/16-e) := mul_le_mul_of_nonneg_right hg (by linarith)
    _ ≤ _ := by
      have ht : 0 ≤ 27*(1/16-e)-1 := by linarith
      nlinarith [mul_nonneg ht (mul_nonneg hd hf)]

theorem sd_choice {p c : ℝ} (hp : 0 ≤ p) (hc : 0 ≤ c) :
    ∃ z : ℝ, 0 ≤ z ∧ z ≤ 1 ∧ z*c-(1-z)*p = 0 := by
  rcases eq_or_lt_of_le (add_nonneg hp hc) with h|h
  · exact ⟨0, le_rfl, zero_le_one, by linarith⟩
  · refine ⟨p/(p+c), div_nonneg hp h.le, (div_le_one h).2 (by linarith), ?_⟩
    field_simp
    ring

end B33

#print axioms B33.sd_two
#print axioms B33.sd_pair
#print axioms B33.sd_three
#print axioms B33.sd_room
#print axioms B33.sd_rates
#print axioms B33.sd_keep
#print axioms B33.sd_ratio
#print axioms B33.sd_choice
