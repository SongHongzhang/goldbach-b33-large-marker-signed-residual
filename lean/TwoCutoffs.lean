import Mathlib

namespace B33

theorem small_cap_reverse {q i t : ℝ}
    (hq : q ≤ 17/32) (hi : i ≤ 0.008) (ht : t ≤ 1/16) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    2*h-q < -0.2 ∧
      2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
        max 0 (θ*v-h) < -0.2 := by
  dsimp
  refine ⟨by linarith, ?_⟩
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  simp only [max_add, add_max, max_lt_iff]
  repeat' first | apply And.intro | linarith

theorem two_caps {p q a j : ℝ} (hl : 7/16 ≤ q) (hu : q ≤ 0.5039) (h : p+q ≤ 1.0148)
    (ha : a ≤ p+max 0 (2*q-1)+0.000001)
    (hj : j ≤ min (1/16) (max 0 (2*p-1)+0.000001)) :
    a ≤ 0.57731 ∧ a+q ≤ 1.02261 ∧
    8*a+29*q+26*j ≤ 20-0.001 ∧ 28*a+61*q+58*j ≤ 48-0.001 := by
  rw [le_min_iff] at hj
  rcases le_total 0 (2*q-1) with hq|hq
  · rw [max_eq_right hq] at ha
    rcases le_total 0 (2*p-1) with hp|hp
    · rw [max_eq_right hp] at hj
      refine ⟨?_,?_,?_,?_⟩ <;> linarith
    · rw [max_eq_left hp] at hj
      refine ⟨?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left hq] at ha
    rcases le_total 0 (2*p-1) with hp|hp
    · rw [max_eq_right hp] at hj
      refine ⟨?_,?_,?_,?_⟩ <;> linarith
    · rw [max_eq_left hp] at hj
      refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem short_vaughan {a q j : ℝ} (ha : a ≤ 0.57732)
    (hs : a+q ≤ 1.02262) (hj : j ≤ 1/16) :
    1.5*a+0.024+j < 0.96 ∧ a+q-0.024 < 0.999 ∧
    a+q/2+2*j < 0.96 ∧ 2*a+1.5*q+j < 1.98 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem six_caps {a q w j : ℝ} (hmin : q/2+j ≤ w)
    (ha : q ≤ a)
    (h₁ : 8*a+29*q+26*j ≤ 20-0.0009) (h₂ : 28*a+61*q+58*j ≤ 48-0.0009) :
    let h := a+q+j-1
    let E := 2*h+q+j-w/2-a
    E-h/3 ≤ -0.00003 ∧ E-w/12 ≤ -0.00003 ∧
    E-(w/2+2*(q+j-w)-a)/6 ≤ -0.00003 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.small_cap_reverse
#print axioms B33.two_caps
#print axioms B33.short_vaughan
#print axioms B33.six_caps
