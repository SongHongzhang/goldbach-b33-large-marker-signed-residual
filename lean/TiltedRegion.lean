import Mathlib

namespace B33

def tilted (p q d : ℝ) : Prop :=
  7/16 ≤ q ∧ q ≤ 0.50445 ∧ 0 ≤ d ∧ d ≤ 1/16 ∧
  2.5*p+1.5*d+q ≤ 1.93741 ∧ p+d+2*q+max 0 ((q-0.5)/2) ≤ 1.578076 ∧
  (q ≤ 0.5 → d ≤ 0.000001)

theorem tilted_first {p q d i : ℝ} (hs : tilted p q d) (hi : i ≤ 1/16) :
    let a := p+d
    let δ := max 0.01 (p+q-1+0.00004)
    a ≤ 0.6 ∧ q+i ≤ 0.56695 ∧ a+q ≤ 1.079 ∧
      4*δ < 7/16 ∧ 1.5*a+δ+i-1 ≤ -0.00005 := by
  rcases hs with ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₈⟩
  dsimp
  have h₇ := le_max_left (0:ℝ) ((q-0.5)/2)
  rcases le_total q 0.5 with h|h <;>
    rcases le_total (0.01:ℝ) (p+q-1+0.00004) with h'|h'
  all_goals try have h₉ := h₈ h
  all_goals first | rw [max_eq_right h'] | rw [max_eq_left h']
  all_goals refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem tilted_split {p q d i l : ℝ} (hs : tilted p q d)
    (hi : i ≤ 1/16) (hl : max 0.01 (p+q-1+0.00004) ≤ l) (hu : l ≤ q/2) :
    let a := p+d
    let y := q+i
    let u := if l ≤ 0.1 then l+d+i else if l ≤ 0.168 then l+i else l
    let v := if l ≤ 0.168 then l+i else l
    a+y-1-u ≤ -0.00004 ∧ 2*(a+y-1)-y+v ≤ -0.002 ∧
    (max a y+y)/2+u+max 0 (u-0.25)/2-0.8203125 ≤ -0.000024 := by
  have ⟨ha,hy,hq,_,_⟩ := tilted_first hs hi
  rcases hs with ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₈⟩
  have he := (le_max_right _ _).trans hl
  have hh := le_max_left (0:ℝ) ((q-0.5)/2)
  have hk := le_max_right (0:ℝ) ((q-0.5)/2)
  dsimp
  split_ifs <;> refine ⟨?_,?_,?_⟩
  all_goals first | linarith | (simp only [max_def]; split_ifs <;> linarith)

theorem tilted_region {p q d : ℝ} (hq : 7/16 ≤ q) (hd : 0 ≤ d) (hd' : d ≤ 1/16)
    (h : (q ≤ 0.5039 ∧ d ≤ max 0 (2*q-1)+0.000001 ∧
       2.5*p+1.5*max 0 (2*q-1)+q ≤ 1.9374 ∧
       p+max 0 (2*q-1)+2*q+max 0 ((q-0.5)/2) ≤ 1.578025) ∨
      (q ≤ 0.50445 ∧ p+2.5*q ≤ 1.765575 ∧ 0.5039 < q)) :
    tilted p q d := by
  unfold tilted
  rcases h with ⟨h₁,h₂,h₃,h₄⟩|⟨h₁,h₂,h₃⟩
  · refine ⟨hq,by linarith,hd,hd',by linarith,by linarith,?_⟩
    intro h
    rw [max_eq_left (by linarith : 2*q-1 ≤ 0)] at h₂
    linarith
  · rw [max_eq_right (by linarith : 0 ≤ (q-0.5)/2)]
    refine ⟨hq,h₁,hd,hd',by linarith,by linarith,?_⟩
    intro h
    linarith

theorem includes_old {p q : ℝ} (hl : 7/16 ≤ q) (hs : q ≤ 0.5039)
    (ho : p+q ≤ 1.0374) :
    2.5*p+1.5*max 0 (2*q-1)+q ≤ 1.9374 ∧
    p+max 0 (2*q-1)+2*q+max 0 ((q-0.5)/2) ≤ 1.578025 := by
  simp only [max_def]
  split_ifs <;> constructor <;> linarith

theorem cross_lengths (a q i l : ℝ) :
    let m := a-q+l
    let h := a+q+i-1
    let f := l+i
    2*m+h+f-a = 2*(1.5*a+l+i-1)+(l-(a+q-1)) := by
  dsimp
  ring

theorem tilted_examples :
    tilted 0.57496 0.5 0.000001 ∧ tilted 0.56047 0.5039 0.007801 ∧
    tilted 0.505 0.504 0.0625 := by
  norm_num [tilted,max_def]

end B33

#print axioms B33.tilted_first
#print axioms B33.tilted_split
#print axioms B33.tilted_region
#print axioms B33.includes_old
#print axioms B33.cross_lengths
#print axioms B33.tilted_examples
