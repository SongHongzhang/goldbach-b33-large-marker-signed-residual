import Mathlib

namespace B33

theorem watt_lengths {Y M d g : ℝ} (hy : 0 < Y) (hm : 0 < M) (h : M ≤ Y)
    (hd : 1 ≤ d) (hg : 1 ≤ g) :
    let Q := Y^2/d
    let N := M/(d*g)
    N^2 ≤ Q ∧ Y*N^3 ≤ Q^2 ∧ d*g*Q*N^2 = Y^2*M^2/(d^2*g) := by
  have hd' : 0 < d := by linarith
  have hg' : 0 < g := by linarith
  dsimp
  refine ⟨?_,?_,by field_simp⟩
  · field_simp
    nlinarith [sq_le_sq₀ hm.le hy.le |>.mpr h,
      le_mul_of_one_le_right (sq_nonneg Y) (one_le_mul_of_one_le_of_one_le hd (one_le_pow₀ hg (n := 2)))]
  · field_simp
    nlinarith [pow_le_pow_left₀ hm.le h 3,
      le_mul_of_one_le_right (show 0 ≤ Y^3 by positivity)
        (one_le_mul_of_one_le_of_one_le hd (one_le_pow₀ hg (n := 3)))]

theorem watt_split {t y : ℝ} (hy : 0.248 ≤ y) :
    (t ≤ 0.113 ∧ 2*0.014*t ≤ 2*0.014*0.113) ∨
    (0.113 < t ∧ 2*0.014*t ≤ 2*0.014*0.113+y*t-2*0.014) := by
  rcases le_or_gt t 0.113 with h|h
  · exact Or.inl ⟨h,by linarith⟩
  · exact Or.inr ⟨h,by nlinarith⟩

theorem watt_sparse {V W Y M : ℝ} (hw : 0 < W) (hv : V = Y/W) :
    V^2*M^2 + Y^2*M^2/W^2 = 2*V^2*M^2 := by
  rw [hv]
  field_simp
  ring

theorem watt_budget {q i t : ℝ} (hq : q ≤ 0.507) (hi : i ≤ 1/16)
    (ht : t ≤ 1/16) (hl : 0.014 < t) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    let w : ℝ := if t ≤ 0.03 then 0 else 0.014
    let e : ℝ := if y < 0.248 then θ else 0.113
    2*h-q ≤ -0.104 ∧ h-y+w < 0 ∧ w < t ∧
    2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-w-2*y) +
      e*w+max 0 (θ*(v-w)-h) ≤ -0.000043 := by
  dsimp
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  split_ifs <;> refine ⟨by linarith, by linarith, by linarith, ?_⟩
  all_goals simp only [max_add, add_max, max_le_iff]
  all_goals repeat' first | apply And.intro | linarith

theorem watt_first {p q d i : ℝ} (hp : p ≤ 0.5465) (hq : q ≤ 0.507)
    (hd : d ≤ 0.01401) (hi : i ≤ 1/16) :
    let δ := max 0.01 (p+q-1+0.00004)
    4*δ < 7/16 ∧ 1.5*(p+d)+δ+i-1 ≤ -0.042 ∧ q+i-1 < -0.43 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem watt_row {p q d i l : ℝ} (hp : p ≤ 0.5465) (hq : q ≤ 0.507)
    (hd : d ≤ 0.01401) (hi : i ≤ 1/16)
    (hl : max 0.01 (p+q-1+0.00004) ≤ l) (hu : l ≤ q/2) :
    let a := p+d
    let y := q+i
    let u := if l ≤ 0.1 then l+d+i else if l ≤ 0.168 then l+i else l
    a+y-1-u ≤ -0.00004 ∧
      2*(a+y-1)-min a y+u ≤ -0.04 ∧
      (a+y)/2+u+max 0 (u-0.25)/2-0.8203125 ≤ -0.0000575 := by
  have h := (le_max_right _ _).trans hl
  dsimp
  simp only [min_def, max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.watt_lengths
#print axioms B33.watt_split
#print axioms B33.watt_sparse
#print axioms B33.watt_budget
#print axioms B33.watt_first
#print axioms B33.watt_row
