import Mathlib

namespace B33
open Finset

theorem stage_short_range {p q i j : ℝ} (hp : 0.569 < p)
    (hl : 0.4618 < q) (hq : q ≤ 0.5) (hs : p+q ≤ 1.115)
    (hi : 0 ≤ i) (hi' : i ≤ 0.00005) (hj : 0 ≤ j) (hj' : j ≤ 1/16) :
    let h := p+i+q+j-1
    p < 0.6532 ∧ p < 8*0.082 ∧ 0.0308 < h ∧ h ≤ 0.17755 ∧
    2*h-(q+j) < -0.1067 ∧ 0.0065 < p+i-(q+j) := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem stage_joint_short_choice {p q i j l loss : ℝ} (hs : p+q ≤ 1.115)
    (hi : i ≤ 0.00005) (hj : j ≤ 1/16)
    (hl : 0.1151 ≤ l) (ht : l ≤ 0.2501) (ha : 0 ≤ loss)
    (hb : loss ≤ 0.00002) :
    let u := (if l ≤ 0.1776 then l+j else l) - loss
    p+i+q+j-1+0.00003 ≤ u ∧ u ≤ 0.2501 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem stage_joint_short_cost {h u v : ℝ} (hh : h ≤ 0.17755) (hu : u ≤ 0.2501)
    (hv : 0.0065 ≤ v) :
    max ((h-1)/2+1.5*u) (2*u-0.5-v/2) + max 0 (0.25-u) ≤ -0.00305 := by
  simp only [max_def]
  split_ifs <;> linarith

theorem stage_first_joint_crossing {x y : ℝ} (hx : x < 0.1151) (hy : y < 0.1151)
    (hs : 0.1151 ≤ x+y) :
    0.1151 ≤ x+y ∧ x+y < 0.2501 := by
  exact ⟨hs, by linarith⟩

theorem stage_short_single {q l : ℝ} (hq : 0.4618 < q) (hq' : q ≤ 0.5)
    (hl : l < 0.1151) :
    0.3467 < q-l ∧ q < 2*0.2501 := by
  constructor <;> linarith


theorem stage_three {q i j b C : ℝ} (hb : 0 ≤ b)
    (hq : q+b ≤ 0.47055) (hi : i ≤ 0.00005) (hj : j ≤ 1/16)
    (hc : 1-b-i-0.0001 ≤ C) :
    q+j+0.0002 < (8/15)*C := by
  linarith

theorem stage_density {s D c Q g : ℕ} (hs : g*c=s) (hQ : Q=s*D)
    (hg : 0 < g) (hc : 0 < c) (hd : 0 < D) :
    (1:ℝ) / ((c:ℝ)*D) = (g:ℝ)/Q := by
  rw [hQ, ← hs]
  push_cast
  have : (g:ℝ) ≠ 0 := by positivity
  field_simp

theorem stage_long {p q i j b l w : ℝ} (hp : p < 0.6532)
    (hs : p+q ≤ 1.115) (hi : i ≤ 0.00005) (hj : j ≤ 1/16)
    (hl : l+b < 0.1151) (hb : 0 ≤ b)
    (hw : p-w = b ∨ (0.47055 < q+b ∧ p-w ≤ (p+b)/2)) :
    let κ := p+i-w+l+j
    κ < 0.499875 ∧ 2*(p+i)+l+j-1 < 0.4841 ∧
    (max κ (2*(p+i)+l+j-1)-0.5)/2 < -0.0000625 := by
  dsimp
  rcases hw with h | ⟨h, h'⟩ <;> rw [max_def] <;> split_ifs <;>
    refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.stage_short_range
#print axioms B33.stage_joint_short_choice
#print axioms B33.stage_joint_short_cost
#print axioms B33.stage_first_joint_crossing
#print axioms B33.stage_short_single
#print axioms B33.stage_three
#print axioms B33.stage_density
#print axioms B33.stage_long
