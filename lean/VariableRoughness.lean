import Mathlib

namespace B33
open Finset

noncomputable def vrCut (ρ w : ℝ) : ℝ :=
  min (0.0415+(0.511475-ρ)) ((0.24999-w)*64/71)

theorem vr_range {ρ w : ℝ} (hr : ρ ≤ 0.511475)
    (hw : 0.200604 ≤ w) (hw' : w ≤ 0.21055) :
    0.03555 < vrCut ρ w ∧ vrCut ρ w < 0.04452 := by
  unfold vrCut
  rw [lt_min_iff]
  refine ⟨⟨?_,?_⟩,?_⟩
  · linarith
  · linarith
  · exact lt_of_le_of_lt (min_le_right _ _) (by linarith)

theorem vr_x {s d e a j g : ℝ} (hd : 0 ≤ d) (hg : 0 ≤ g) (he : 0 ≤ e)
    (ha : 0 ≤ a) (ha' : a ≤ e) (hj : 0 ≤ j) (hj' : j ≤ 0.000001)
    (hs : 0.1381+d+e+(g+d)/3+0.000004 < s)
    (hs' : s < 0.14805-g-max d e) :
    let u := s+0.0625-e+a+j
    0.200604 < u ∧ u ≤ s+0.0625+0.000001 ∧
    0.200604 < s+0.0625 ∧ s+0.0625 < 0.21055-g-d := by
  dsimp
  have := le_max_left d e
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem vr_caps {ρ w u x t : ℝ} (hx : x ≤ ρ+0.062501)
    (ht : t ≤ vrCut ρ w) (hu : u ≤ w+0.000001) :
    x+t ≤ 0.615476 ∧ u+1.109375*t ≤ 0.249991 := by
  unfold vrCut at ht
  rw [le_min_iff] at ht
  constructor <;> linarith

theorem vr_estimate {x y u t : ℝ} (hx : x ≤ 0.573976) (hy : y ≤ x)
    (hy' : 0.5644 ≤ y) (hu : 0.200604 ≤ u) (hu' : u ≤ 0.210551)
    (ht : 0.0355 ≤ t) (ht' : t ≤ 0.04452) (hc : x+t ≤ 0.615476)
    (hd : u+1.109375*t ≤ 0.249991) :
    let h := x+y+t-1
    let E := (x+y)/2+u-0.8203125+1.6796875*t
    (-0.0463) ≤ h-u ∧ h-u ≤ -0.01115 ∧ 2*h-y ≤ -0.189 ∧
      2*u+2*t ≤ 0.49222 ∧ 1+u-2*x ≥ 0.05265 ∧
      E+h-u-0.05255/4 ≤ -0.000314 ∧ E-h/2 ≤ -0.0572 ∧
      E-25*h/64 ≤ -0.036 ∧ u-0.25+(y-x)/2+1.109375*t ≤ -0.000009 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem vr_divisor {a b d : ℕ} (h : d ∣ a*b) (hc : d.Coprime b) :
    d ∣ a := hc.dvd_of_dvd_mul_right h

theorem vr_gap {h u g : ℝ} (hl : -0.0463 ≤ h-u) (hr : h-u ≤ -0.01115)
    (hg : g ≤ 0.004976 ∨ 0.05255 ≤ g) :
    h+0.006 ≤ u-g ∨ (0.05255 ≤ g ∧ u-g ≤ h-0.006) := by
  rcases hg with a|a
  · left; linarith
  · exact Or.inr ⟨a, by linarith⟩

theorem vr_scale (e g h u : ℝ) :
    e-9*g/4+(h-u+g) = (e+h-u-g/4)-g := by ring

theorem vr_box {ρ w : ℝ} (hr : ρ ≤ 0.50713) (hw : w ≤ 0.20655) :
    0.039 < vrCut ρ w := by
  unfold vrCut
  rw [lt_min_iff]
  constructor <;> linarith

theorem vr_eight {α v t : ℝ} {k : ℕ} (ha : 0.56955 < α) (hv : 0.0582357 < v)
    (ht : 0.0415 ≤ t) (h : α+v+k*t ≤ 1) : k ≤ 8 := by
  by_contra! hn
  have hk : (9 : ℝ) ≤ k := by exact_mod_cast hn
  nlinarith

end B33
#print axioms B33.vr_range
#print axioms B33.vr_x
#print axioms B33.vr_caps
#print axioms B33.vr_estimate
#print axioms B33.vr_divisor
#print axioms B33.vr_gap
#print axioms B33.vr_scale
#print axioms B33.vr_box
#print axioms B33.vr_eight
