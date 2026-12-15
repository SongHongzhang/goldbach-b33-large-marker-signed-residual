import Mathlib

namespace B33
open Finset

theorem fw_geom {R : Type*} [CommRing R] (u : R) :
    (1-u)*(1+u+u^2+u^3+u^4+u^5+u^6) = 1-u^7 := by ring

theorem fw_thin {x l t : ℝ} (hx : l < x) (hu : x < l+0.00995)
    (hb : t ≤ 0.0394) :
    (x-t ≤ l → l-0.05255 < x-t) ∧
    (l+0.00995 ≤ x+t → x+t < l+0.00995+0.05255) := by
  constructor <;> intro <;> linarith

theorem fw_total {l s a b : ℝ} (hl : l < s-a) (hr : s+b < l+0.00995) :
    a+b < 0.00995 := by linarith

theorem fw_terminal {v d : ℝ}
    (h : (0.1381 < v ∧ d ≤ 0.12495) ∨ (0.2631 < v ∧ d ≤ 0.24995) ∨
         (0.0394 < v ∧ d < 0.00995)) : 0.01315 < v-d := by
  rcases h with h|h|h <;> linarith

theorem fw_short {g s : ℝ} (hg : 0.01315 < g) (hu : g ≤ 0.05255)
    (h : (0.1381 < s ∧ s < 0.14805) ∨ (0.2006 < s ∧ s < 0.21055)) :
    ((0.14805 ≤ s+g ∧ s+g ≤ 0.2006) ∨ (0.21055 ≤ s+g ∧ s+g ≤ 0.2631)) ∧
    ((0.08555 ≤ s-g ∧ s-g ≤ 0.1381) ∨ (0.14805 ≤ s-g ∧ s-g ≤ 0.2006)) := by
  rcases h with h|h <;> constructor
  · left; constructor <;> linarith
  · left; constructor <;> linarith
  · right; constructor <;> linarith
  · right; constructor <;> linarith

theorem fw_keep {c : ℝ} (h : c < 0.00995) :
    0.08555+c < 0.12495 ∧ 0.21055+c < 0.24995 ∧ 7*(0.0394:ℝ) > 0.24995 ∧
    0.2631+0.05255+0.2006 > (0.511475:ℝ) ∧
    2*(0.2631:ℝ)+0.05255 > 0.5785 ∧
    0.2631+0.1381+0.2006 > (0.5785:ℝ) ∧
    0.2631+2*0.1381+0.05255 > (0.5785:ℝ) := by
  exact ⟨by linarith, by linarith, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

theorem fw_right (g x y z : ℝ) :
    (z-g*z)*(x-g^2) + z*(y-g*x) = z*(x+y-g^2-2*g*x+g^3) := by ring

theorem fw_left (g x y z : ℝ) :
    z^2/2 + z*(-g*y-y*g-x^2+g^2*x+g*x*g+x*g^2-g^4) +
      (-x^2)^2/2 - x^4/4 =
    z^2/2 - z*(2*g*y+x^2) + 3*z*g^2*x - z*g^4 + x^4/4 := by ring

end B33

#print axioms B33.fw_geom
#print axioms B33.fw_thin
#print axioms B33.fw_total
#print axioms B33.fw_terminal
#print axioms B33.fw_short
#print axioms B33.fw_keep
#print axioms B33.fw_right
#print axioms B33.fw_left
