import Mathlib

namespace B33

theorem joint_inverse {R : Type*} [CommRing R] {f g w : R} (h : f*g = 1) :
    f = 2*w-w*w*g+(1-w*g)*(f-w) := by
  linear_combination w*h

theorem joint_peel {x y t a b h : ℝ}
    (hx : 0.10775 < x) (hx' : x < 0.11255)
    (hy : 0.17025 < y) (hy' : y < 0.17505)
    (ha : 0.060608 < a) (hb : 0.060608 < b)
    (ha' : a ≤ 0.0625) (hb' : b ≤ 0.0625) (hh : h ≤ 0.175)
    (ht : 0.0048 ≤ t) (hu : t ≤ 0.03125) :
    h+0.000005 ≤ x+a+b-t ∧ x+a+b-t ≤ 0.320311-h/2 ∧
    h+0.000005 ≤ y+t ∧ y+t ≤ 0.320311-h/2 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem joint_extremes {x y a b c e s t h : ℝ}
    (hx : 0.10775 < x) (hx' : x < 0.11255)
    (hy : 0.17025 < y) (hy' : y < 0.17505)
    (ha : 0.060608 < a) (hb : 0.060608 < b) (ha' : a ≤ 0.0625)
    (hc : 0 ≤ c) (hc' : c ≤ 0.0048) (he : e ≤ 0.0048)
    (hs : 0 ≤ s) (hs' : s ≤ 0.0048) (ht : t ≤ 8*0.0048) (hh : h ≤ 0.175) :
    h+0.00001 ≤ x-s+(a-c)+(b-e) ∧ x-s+t+(a-c) ≤ 0.32031-h/2 ∧
    h+0.00001 ≤ y-s+(b-e) ∧ y-s+t ≤ 0.32031-h/2 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem joint_width {r b t h : ℝ}
    (hh : h ≤ 0.175) (hb : b ≤ 0.0625)
    (hq : 0.32031-h/2 < r+b) (hl : r+t < h+0.00001) :
    0.32030-1.5*h+t < b ∧ 0.0578+t < b ∧ t < 0.0047 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem joint_guard {v h c s t : ℝ} (hc : 0 ≤ c) (hs : 0 ≤ s)
    (hs' : s+c ≤ 5*0.0000001) (ht : t ≤ 10*0.0000001) :
    (0.320311-h/2 < v → 0.32031-h/2 < v-s-c) ∧
    (v < h+0.000005 → v-s-c+t < h+0.00001) := by
  constructor <;> intro hv <;> linarith

theorem joint_volume {a b h t : ℝ} (ha : a ≤ 0.0625)
    (hh : h ≤ 0.05+a+b)
    (hk : 0.32030-1.5*h+t < b) : 0.06062+0.4*t < b := by
  linarith

end B33

#print axioms B33.joint_inverse
#print axioms B33.joint_peel
#print axioms B33.joint_extremes
#print axioms B33.joint_width
#print axioms B33.joint_guard
#print axioms B33.joint_volume
