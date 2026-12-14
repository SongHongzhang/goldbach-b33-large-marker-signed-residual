import Mathlib

namespace B33

theorem free_length_budget {q i t : ℝ} (hq : q ≤ 0.51) (hi : i ≤ 1/16)
    (ht : t ≤ 1/16) (hl : 0.03 ≤ t) (hc : i ≤ 0.061 ∨ t ≤ 0.06025) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    let w : ℝ := if t < 0.045 then 0 else 0.02
    2*h-q ≤ -0.095 ∧ h-y+w ≤ -0.005 ∧ 0.025 ≤ t-w ∧
    2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-w-2*y) +
      θ*w+max 0 (θ*(v-w)-h) ≤ -0.00025 := by
  dsimp
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  rcases hc with hc|hc <;> split_ifs <;> refine ⟨by linarith, by linarith, by linarith, ?_⟩
  all_goals simp only [max_add, add_max, max_le_iff]
  all_goals repeat' first | apply And.intro | linarith

theorem free_switch {r e : ℝ} (hr : 0.00225 < r) (hs : r ≤ 0.03125)
    (hl : 0.061 < r+e) (hu : r+e ≤ 1/16) :
    let t := if 0.03 ≤ r then r else e
    0.03 ≤ t ∧ t ≤ 0.06025 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem free_transfer {s x : ℝ} (hs : 0 ≤ s) (hu : s+x ≤ 1/16) :
    (s ≤ 0.00225 → 0.061 < s+x → 0.05875 < x) ∧
    (0.06025 < x → s < 0.00225 ∧ 0.06025 < s+x) := by
  refine ⟨fun h k => ?_, fun h => ⟨?_,?_⟩⟩ <;> linarith

theorem free_marker {p q x i u : ℝ} (hp : p ≤ 0.51) (hq : q ≤ 0.51)
    (hx : x ≤ 1/16) (hi : i ≤ 1/16) (hu : u ≤ 0.2478) :
    (p+x+q+i)/2+u+max 0 (u-0.25)/2 ≤ 0.82030 := by
  rw [max_eq_left (by linarith : u-0.25 ≤ 0)]
  linarith

theorem free_short {c r v s x : ℝ} (hp : c+r+v ≤ 0.51)
    (hr : 0.2478 < r) (hv : 0.2478 < v) (hx : 0.06025 < x)
    (hd : s+x ≤ 1/16) :
    c < 0.0144 ∧ s < 0.00225 ∧ c+s < 0.01665 ∧
      (0.00225:ℝ)/2-0.001 = 0.000125 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem free_log (T a b : ℝ) :
    T - (a+b) = (T-a) - b ∧ T - (a+b) = (T-b) - a := by
  constructor <;> ring

theorem free_boundary {X W : ℝ} (hx : 0 < X) (hw : W < 2*X)
    {s x : ℝ} (h : s = 1 ∨ 2 ≤ s) (hl : X < x) (hu : s*x ≤ W) :
    s = 1 ∧ x ≤ W := by
  rcases h with h|h
  · rw [h,one_mul] at hu
    exact ⟨h,hu⟩
  · nlinarith

theorem free_hyperbola {a b T : ℝ} (ht : 0 ≤ T) (h : a*b ≤ T^2) :
    (a ≤ T ∧ b ≤ T) ∨ (a ≤ T ∧ T < b) ∨ (T < a ∧ b ≤ T) := by
  rcases le_or_gt a T with h'|h' <;> rcases le_or_gt b T with h''|h''
  · exact Or.inl ⟨h',h''⟩
  · exact Or.inr (Or.inl ⟨h',h''⟩)
  · exact Or.inr (Or.inr ⟨h',h''⟩)
  · nlinarith

end B33

#print axioms B33.free_length_budget
#print axioms B33.free_switch
#print axioms B33.free_transfer
#print axioms B33.free_marker
#print axioms B33.free_short
#print axioms B33.free_log
#print axioms B33.free_boundary
#print axioms B33.free_hyperbola
