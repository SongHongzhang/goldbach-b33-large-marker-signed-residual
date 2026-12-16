import Mathlib

namespace B33

theorem slope_corner {q : ℝ} :
    let lo := 151/128-q/8
    let hi := (23/8+q)/3
    197/176 ≤ max lo hi ∧ (lo = hi ↔ q = 85/176) ∧
    (q ≤ 85/176 → hi ≤ lo) ∧ (85/176 ≤ q → lo ≤ hi) := by
  dsimp
  have h := le_max_left (151/128-q/8) ((23/8+q)/3)
  have h' := le_max_right (151/128-q/8) ((23/8+q)/3)
  refine ⟨by linarith, ⟨fun _ => by linarith, fun _ => by linarith⟩,
    fun _ => by linarith, fun _ => by linarith⟩

theorem slope_switch {a y s t : ℝ}
    (hs : a+y ≤ 19/16) (hk : s+t ≤ 1/2) :
    min (2*a+t-1) (2*y+s-1) ≤ 7/16 := by
  rcases min_choice (2*a+t-1) (2*y+s-1) with h | h
  · have hh := min_le_right (2*a+t-1) (2*y+s-1)
    linarith
  · have hh := min_le_left (2*a+t-1) (2*y+s-1)
    linarith

theorem slope_ranges {p q i j e : ℝ}
    (he : 0 < e) (he' : e ≤ 0.00001) (hi : 0 ≤ i) (hi' : i ≤ e)
    (hj : 0 ≤ j) (hj' : j ≤ 1/16) (hq : 0.4618 < q) (hq' : q ≤ 0.5)
    (hs : 1.119 ≤ p+q) (hs' : p+q ≤ 9/8-20*e) :
    let a := p+i
    let y := q+j
    let h := a+y-1
    let T := p+q-1+2*e
    p < 8*0.083 ∧ p+1/3 < 0.997 ∧ h ≤ 3/16 ∧ 0 < h ∧
    a-y ≥ 0.0565 ∧ 2*h-y < -0.086 ∧ 2*T < 0.2501 ∧
    q-T > 0.336 ∧ y-0.2501 > 0.21 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem slope_spectrum {u h v : ℝ}
    (hu : u ≤ 0.2501) (hh : h ≤ 3/16) (hv : 0.0565 ≤ v) :
    max ((h-1)/2+1.5*u) (2*u-0.5-v/2)+max 0 (1/4-u) ≤ -0.028 := by
  rcases max_choice ((h-1)/2+1.5*u) (2*u-0.5-v/2) with h₁ | h₁ <;> rw [h₁] <;>
    rcases max_choice (0:ℝ) (1/4-u) with h₂ | h₂ <;> rw [h₂] <;> linarith

theorem slope_triple {p q b i j e : ℝ}
    (he : 0 < e) (he' : e ≤ 0.00001) (hi : i ≤ e)
    (hj : j ≤ 1/16)
    (hs : p+q ≤ max (151/128-q/8) ((23/8+q)/3)-20*e)
    (hb : 0 ≤ b) (hl : 2*(7/16-(p+q-1+2*e)-2*e)+b < p) :
    let d := q+j
    let k := 1-p-i
    let c := 1-b-i
    q < 85/176 ∧ 3*d+k-2*c ≤ -80*e ∧
    2.5*d-c-k ≤ -60*e ∧ 1.75*d-c < -0.035 := by
  dsimp
  have hh : p+q ≤ 151/128-q/8-20*e := by
    rcases max_choice (151/128-q/8) ((23/8+q)/3) with hx | hx <;> linarith
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem slope_last {p q l b i j w e : ℝ}
    (hi : i ≤ e) (hj : j ≤ 1/16) (hl : l+b < p+q-1+2*e)
    (hw : p-w-b ≤ 7/16-(p+q-1+2*e)-2*e) :
    p+i-w+l+j < 1/2-e := by linarith

#print axioms slope_corner
#print axioms slope_switch
#print axioms slope_ranges
#print axioms slope_spectrum
#print axioms slope_triple
#print axioms slope_last
end B33
