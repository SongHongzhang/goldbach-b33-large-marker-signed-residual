import Mathlib

namespace B33

theorem second_swap {p b x t w : ℝ} (hp : 0.507 < p) (hp' : p < 0.5708)
    (hb : 0.5541 < b) (hx : 0.12495 < x) (ht : 0 ≤ t)
    (hx' : x+t < 0.14035) (hw : w = p-x-t) :
    0.36665 < w ∧ w < 0.44585 ∧ 0.10825 < b-w ∧
      0.55415 < 1-w ∧ 1-w < 0.63335 := by
  exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

theorem second_triple {h u : ℝ} (hh : h ≤ 0.2028) (hu : u ≤ 0.20286)
    (hc : h+0.00005 ≤ u) :
    h-u ≤ -0.00005 ∧ (1+h)/2+u-0.8203125 ≤ -0.0160125 := by
  constructor <;> linarith

theorem second_order {p q a b d i x t r w : ℝ}
    (ha : a = p+d) (hb : b = q+i) (hw : w = p-x-t)
    (hl : x+d+t+r < b-w+0.00005) (hr : x+i+t+r < b-w+0.00005) :
    max (a-b) (p-q)+r < 0.00005 := by
  rcases le_total (a-b) (p-q) with he|he
  · rw [max_eq_right he]; linarith
  · rw [max_eq_left he]; linarith

theorem second_level {h x d i t v : ℝ} (hh : h ≤ 0.2028) (hi : i ≤ 0.0625)
    (ht : 0 ≤ t) (hu : x+d+t < h+0.00005)
    (hv : 0.24995+min v 0.0616/4 < x+d+i) :
    v < 0.0616 ∧ 0.7496 < 4*h-v := by
  rcases le_total v 0.0616 with he|he
  · rw [min_eq_left he] at hv
    constructor <;> linarith
  · rw [min_eq_right he] at hv
    exfalso; linarith

theorem second_shift {a b h w : ℝ} (hh : h = a+b-1) :
    h - max 0 (a+w-1) = min h (b-w) := by
  rcases le_total 0 (a+w-1) with he|he
  · rw [max_eq_right he, min_eq_right (by linarith : b-w ≤ h)]
    linarith
  · rw [max_eq_left he, min_eq_left (by linarith : h ≤ b-w)]
    linarith

theorem second_joint {p q d i a b h v t s e : ℝ}
    (ha : a = p+d) (hb : b = q+i) (hh : h = a+b-1)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (hv : b-a+e ≤ v)
    (hl : 4*t+6*s < 4*(h-e)-v-0.74952) :
    4*t+6*s+5*e < 5*p+3*q-4.24952 ∧
    4*t+6*s+5*e+b-a < 4*h-0.74952 := by
  constructor <;> linarith

theorem second_marker {p q t : ℝ} (hs : p+q ≤ 1.0778)
    (hl : 4*t < 5*p+3*q-4.24952)
    (hu : p-q < 0.00005) :
    0.50806+2*t < p ∧ p < 0.538925 := by
  constructor <;> linarith

theorem second_ratio {a b w h v t s e : ℝ}
    (hh : h = a+b-1) (he : a+w-1 ≤ e)
    (hv : b-a+e ≤ v)
    (hl : 4*t+6*s < 4*(h-e)-v-0.74952) :
    5*w+4*t+6*s < 3*b+0.25048 := by linarith

theorem second_free_order {a b x t r w d i c f : ℝ}
    (hw : w = a-d-x-t)
    (hl : x+(d-c)+t+r+c+f < b-w+0.00006)
    (hr : x+(i-f)+t+r+c+f < b-w+0.00006) :
    a-b+r+f < 0.00006 ∧ (a-d)-(b-i)+r+c < 0.00006 := by
  constructor <;> linarith

theorem second_width {b a h t s e : ℝ} (hh : h ≤ 0.2028)
    (ht : 0 ≤ t) (hs : 0 ≤ s) (ha : a-b < 0.00005)
    (hl : 4*t+6*s+5*e+b-a < 4*h-0.74952) :
    e < 0.012346 := by linarith

end B33

#print axioms B33.second_swap
#print axioms B33.second_triple
#print axioms B33.second_order
#print axioms B33.second_level
#print axioms B33.second_shift
#print axioms B33.second_joint
#print axioms B33.second_marker
#print axioms B33.second_ratio
#print axioms B33.second_free_order
#print axioms B33.second_width
