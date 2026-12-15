import Mathlib

namespace B33

theorem dual_corrections {a b e : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (he : 0 ≤ e) (he' : e ≤ a+b) :
    let E := 2*a+3*b
    b+e/2-E ≤ 0 ∧ b-(E+e)/2-(a+b)/4 ≤ 0 ∧ b+(a+b)/4-E ≤ 0 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem dual_rectangle {d c k a b e m v : ℝ}
    (hm : m ≤ 2*d+k-c-(2*a+3*b-e)) (hv : v ≤ d-k-e)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (he : 0 ≤ e) (he' : e ≤ a+b) :
    let r := d-a-b
    m+v/2-r-a ≤ (3*d+k-2*c)/2 ∧
    m/2+v+r/4-r-a ≤ (2.5*d-c-k)/2 ∧
    m+v-r/4-r-a ≤ 1.75*d-c := by
  obtain ⟨h₁,h₂,h₃⟩ := dual_corrections ha hb he he'
  dsimp at *
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem dual_gate {p q i j b t : ℝ}
    (ht : 0 < t) (ht' : t ≤ 0.00032) (hb : 0 ≤ b)
    (hs : p+q ≤ 197/176-t) (hi : i ≤ t/100) (hj : j ≤ 1/16)
    (hl : 2*(7/16-(197/176-t-1+2*(t/100))-2*(t/100))+b < p) :
    let d := q+j
    let k := 1-p-i
    let c := 1-b-i
    3*d+k-2*c < -10*t-2*b ∧ 2.5*d-c-k < -5*t-b/2 ∧
    1.75*d-c < -0.045 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem dual_windows {t i j l p q loss : ℝ} (ht : 0 < t) (ht' : t ≤ 0.00032)
    (hs : p+q ≤ 197/176-t) (hi : i ≤ t/100) (hj : j ≤ 1/16)
    (hq : 0.4618 < q) (hl : 197/176-t-1+2*(t/100) ≤ l) (hl' : l ≤ 0.2501)
    (ha : 0 ≤ loss) (hb : loss ≤ t/200) :
    let u := (if l ≤ 197/176-t-1+2*(t/100)+1/16 then l+j else l) - loss
    p < 0.65752 ∧ p < 8*0.083 ∧ p+i+q+j-1 < 0.182 ∧
    p+i+q+j-1+t/200 ≤ u ∧ u ≤ 0.2501 := by
  dsimp
  split_ifs <;> refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem dual_last {p q l b i j w t : ℝ} (ht : 0 < t) (ht' : t ≤ 0.00032)
    (hp : p < 0.65752) (hq : 0.4618 < q)
    (hi : i ≤ t/100) (hj : j ≤ 1/16)
    (hb : 0 ≤ b) (hl : l+b < 197/176-t-1+2*(t/100))
    (hw : p-w-b ≤ 7/16-(197/176-t-1+2*(t/100))-2*(t/100)) :
    q-l > 0.3424 ∧ p+i-w+l+j < 1/2-t/100 ∧
    2*(p+i)+l+j-1 < 0.497 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem dual_tie :
    let a : ℚ := 7/11
    let q : ℚ := 85/176
    let d := q+1/16
    let k := 1-a
    a+q = 197/176 ∧ 3*d+k = 2 ∧ 5*d/2 = 1+k ∧
      a/2+(a+q-1)+1/16 = 1/2 := by
  norm_num

end B33

#print axioms B33.dual_corrections
#print axioms B33.dual_rectangle
#print axioms B33.dual_gate
#print axioms B33.dual_windows
#print axioms B33.dual_last
#print axioms B33.dual_tie
