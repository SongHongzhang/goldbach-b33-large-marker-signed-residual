import Mathlib

namespace B33
open Finset

theorem pt_left {a d l : ℝ} (ha : 0.57837 ≤ a) (ha' : a ≤ 0.57840)
    (hd : 0.004 ≤ d) (hd' : d ≤ 0.00406) (hl : 0.037 ≤ l) (hl' : l ≤ 0.038) :
    let v := 0.0625-d
    0.0582357 < v ∧ v < 0.0625 ∧ 0.32 < 1-a-v-l ∧ 1-a-v-l < 0.33 ∧
    1-a < 0.56955 ∧ 0.5785 < a+l := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem pt_moduli {a d e ρ j : ℝ} (ha : 0.57837 ≤ a) (hρ : 0.507 < ρ)
    (h : a + ρ ≤ 1.0855) (hd : 0.004 ≤ d) (he : 0 ≤ e) (he' : e ≤ 0.00001)
    (hj : 0 ≤ j) (hj' : j ≤ 0.000001) :
    let y := ρ+0.0625-e+j
    0.56949 < y ∧ y ≤ 0.569701 ∧ 0.507 < ρ ∧ ρ ≤ 0.50713 ∧
      0.21055-(1.0855-a-ρ)-d+j ≤ 0.206551 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem pt_inner {ρ e j s : ℝ} (hr : 0.507 < ρ) (hr' : ρ ≤ 0.50713)
    (he : 0 ≤ e) (he' : e ≤ 0.00001) (hj : 0 ≤ j) (hj' : j ≤ 0.000001)
    (hs : (0.1381 < s ∧ s < 0.14405) ∨ (0.2006 < s ∧ s < 0.20655)) :
    let u := if s < 0.15 then s+0.0625-e+j else s
    0.19065 < u ∧ u ≤ 0.206551 ∧ ρ+0.0625-e+j-u ≤ 0.373376 := by
  dsimp
  split <;> rcases hs with ⟨_,_⟩|⟨_,_⟩ <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem pt_level {a y u l : ℝ} (ha : a ≤ 0.569701) (hy : y ≤ a)
    (hu : 0.19065 ≤ u) (hv : u ≤ 0.206551) (ho : y-u ≤ 0.373376)
    (hl : l ≤ 0.038) :
    let h := a+y+l-1
    let E := (a+y)/2+u-0.8203125+1.6796875*l
    h-u ≤ -0.018923 ∧ 2*h-y ≤ -0.214897 ∧
      2*u+2*l ≤ 0.489102 ∧ 1+u-2*a ≥ 0.051248 ∧
      E+h-u ≤ -0.009381 ∧ E-h/2 ≤ -0.068933 ∧ E-25*h/64 ≤ -0.04953 ∧
      u-0.25+(y-a)/2+1.109375*l ≤ -0.00129275 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem pt_width {a ρ d e : ℝ} (ha : 0.57837 ≤ a) (ha' : a ≤ 0.57840)
    (hr : 0.50702 ≤ ρ) (hr' : ρ ≤ 0.50704) (hd : 0.004 ≤ d) (hd' : d ≤ 0.00406)
    (he' : e ≤ 0.00001) :
    let G := 1.0855-a-ρ
    0 ≤ G ∧ G ≤ 0.00011 ∧ 0.06255 < a-ρ ∧
      0.000316 ≤ 0.00995-G-d-e-max d e-(G+d)/3-0.000004 := by
  dsimp
  rw [max_eq_left (show e ≤ d by linarith)]
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem pt_no_three {d e g : ℝ} (hd : 0.004 ≤ d) (he : 0 ≤ e) (hg : 0 ≤ g) :
    0.0068 < 6*d+5*e+3*g := by linarith

theorem pt_error {x y m b e : ℝ} (hx : |x-m| ≤ e) (hy : |y-b| ≤ e)
    (h : b ≤ 0.63*m+e) : y ≤ 0.63*x+3*e := by
  rcases abs_le.mp hx with ⟨_,_⟩
  rcases abs_le.mp hy with ⟨_,_⟩
  linarith

end B33
#print axioms B33.pt_left
#print axioms B33.pt_moduli
#print axioms B33.pt_inner
#print axioms B33.pt_level
#print axioms B33.pt_width
#print axioms B33.pt_no_three
#print axioms B33.pt_error
