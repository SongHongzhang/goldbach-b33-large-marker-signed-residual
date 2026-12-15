import Mathlib

namespace B33
open Finset

theorem small_row {p q : ℝ} (hp : p ≤ 0.569) (hq : q ≤ 0.5) :
    2.5*p+q ≤ 1.9374 ∧ p+2*q ≤ 1.578025 := by
  constructor <;> linarith

theorem short_range {p q i j : ℝ} (hp : 0.569 < p)
    (hl : 0.4618 < q) (hq : q ≤ 0.5) (hs : p+q ≤ 1.112)
    (hi : 0 ≤ i) (hi' : i ≤ 0.00005) (hj : 0 ≤ j) (hj' : j ≤ 1/16) :
    let h := p+i+q+j-1
    p < 0.6502 ∧ p < 8*0.082 ∧ 0.0308 < h ∧ h ≤ 0.17455 ∧
    2*h-(q+j) < -0.1126 ∧ 0.0065 < p+i-(q+j) := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem joint_short_choice {p q i j l loss : ℝ} (hs : p+q ≤ 1.112)
    (hi : i ≤ 0.00005) (hj : j ≤ 1/16)
    (hl : 0.1121 ≤ l) (ht : l ≤ 0.2501) (ha : 0 ≤ loss)
    (hb : loss ≤ 0.00002) :
    let u := (if l ≤ 0.1746 then l+j else l) - loss
    p+i+q+j-1+0.00003 ≤ u ∧ u ≤ 0.2501 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem joint_short_cost {h u v : ℝ} (hh : h ≤ 0.17455) (hu : u ≤ 0.2501)
    (hv : 0.0065 ≤ v) :
    max ((h-1)/2+1.5*u) (2*u-0.5-v/2) + max 0 (0.25-u) ≤ -0.00305 := by
  simp only [max_def]
  split_ifs <;> linarith

theorem first_joint_crossing {x y : ℝ} (hx : x < 0.1121) (hy : y < 0.1121)
    (hs : 0.1121 ≤ x+y) :
    0.1121 ≤ x+y ∧ x+y < 0.2501 := by
  exact ⟨hs, by linarith⟩

theorem short_single {q l : ℝ} (hq : 0.4618 < q) (hq' : q ≤ 0.5)
    (hl : l < 0.1121) :
    0.3497 < q-l ∧ q < 2*0.2501 := by
  constructor <;> linarith

theorem short_completion {p i j l f w : ℝ}
    (hp : p ≤ 0.6502) (hi : i ≤ 0.00005) (hj : j ≤ 1/16)
    (hl : l+f < 0.1121) (hf : 0 ≤ f) (hw : p-w ≤ (p+f)/2) :
    let κ := p+i-w+l+j
    κ < 0.49975 ∧ 2*(p+i)+l+j-1 < 0.4751 ∧
    (max κ (2*(p+i)+l+j-1)-0.5)/2 < -0.000125 := by
  dsimp
  rw [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.small_row
#print axioms B33.short_range
#print axioms B33.joint_short_choice
#print axioms B33.joint_short_cost
#print axioms B33.first_joint_crossing
#print axioms B33.short_single
#print axioms B33.short_completion
