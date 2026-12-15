import Mathlib

namespace B33

theorem right_low {q i t : ℝ} (hq : q ≤ 0.507) (hi : i ≤ 1/16)
    (ht : t ≤ 0.01401) (hl : 2*q-1+0.000004 ≤ t) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    2*h-q ≤ -0.2 ∧ h-y ≤ -0.000004 ∧
    2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
      max 0 (θ*v-h) ≤ -0.18 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem right_range {p q i j : ℝ} (hq : 0.5 < q) (hr : q ≤ 0.507)
    (hs : p+3*q ≤ 2.1248) (hi : i ≤ 2*q-1+0.00001)
    (hj : j ≤ 1/16) :
    let T := 1.1249-2*q
    0.1109 ≤ T ∧ T < 0.125 ∧ 2*T < q/2 ∧
    p+i < 0.625 ∧ q+j ≤ 0.5695 ∧ p+i+q+j-1 ≤ 0.18731 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem right_inner {p q i j l loss : ℝ} (hq : 0.5 < q)
    (hr : q ≤ 0.507) (hs : p+3*q ≤ 2.1248)
    (hi : i ≤ 2*q-1+0.00001) (hj : j ≤ 1/16)
    (hl : 1.1249-2*q ≤ l) (hu : l ≤ q/2)
    (ha : 0 ≤ loss) (hb : loss ≤ 0.00004) :
    let u := (if l ≤ 0.125 then l+i+j else if l ≤ 0.1874 then l+j else l)-loss
    p+i+q+j-1+0.00005 ≤ u ∧ u ≤ q/2 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem right_spectrum {p q i j u : ℝ} (hq : 0.5 < q) (hr : q ≤ 0.507)
    (hs : p+3*q ≤ 2.1248) (hi : i ≤ 2*q-1+0.00001) (hi' : 0 ≤ i)
    (hj : j ≤ 1/16) (hu : u ≤ q/2)
    (ha : q ≤ 0.5028 ∨ p+4.5*q ≤ 2.82805 ∨ 3*q-0.9374 ≤ p) :
    let h := p+i+q+j-1
    let v := |p+i-(q+j)|
    (1+h)/2+u+max 0 (u-1/4)/2-0.8203125 ≤ -0.0000125 ∨
    max ((h-1)/2+1.5*u) (2*u-0.5-v/2)+max 0 (1/4-u) ≤ -0.00004 := by
  dsimp
  by_cases hb : p+i-(q+j) ≤ 2*q-1+0.00008
  · left
    rcases ha with ha | ha | ha <;> rw [max_def] <;> split_ifs <;> linarith
  · right
    rw [abs_of_pos (by linarith : 0 < p+i-(q+j))]
    simp only [max_def]
    split_ifs <;> linarith

theorem right_completion {p q i j b l w : ℝ} (hq : 0.5 < q)
    (hs : p+3*q ≤ 2.1248) (hi : i ≤ 2*q-1+0.00001) (hj : j ≤ 1/16)
    (hb : 0 ≤ b) (hl : b+l < 1.1249-2*q) (hw : p-w ≤ (p+b)/2) :
    q-l > 0.375 ∧ p+i-w+l+j < 0.49981 ∧ 2*(p+i)+l+j-1 < 0.438 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem right_overlap {p q : ℝ} (hq : q ≤ 0.5028)
    (hp : p ≤ 0.6164) : p+3*q ≤ 2.1248 := by linarith

end B33

#print axioms B33.right_low
#print axioms B33.right_range
#print axioms B33.right_inner
#print axioms B33.right_spectrum
#print axioms B33.right_completion
#print axioms B33.right_overlap
