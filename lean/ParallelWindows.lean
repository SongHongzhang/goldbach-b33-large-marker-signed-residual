import Mathlib
namespace B33

theorem paired_shapes {T J W H Q n : ℝ} (hj : 0 < J) (hw : 0 < W)
    (hn : 0 < n) (h : H = J*Q^2*T/n) :
    let Y := T^2
    let V := Y/W
    let B := V/J
    B*J = V ∧ B^2*J^2+H*B*J = V^2+H*V ∧ H*B*T*n*W = Q^2*Y^2 := by
  dsimp
  subst H
  constructor
  · field_simp
  constructor <;> field_simp

theorem window_shift {q i u : ℝ} (hi : i ≤ 1/16) :
    let h := 2*q+i+(u+1/16)-1
    let y := 2*(u+1/16)
    h ≤ 2*q+2*(1/16)+u-1 ∧ h+3*(u+1/16)-i = 2*q-1+2*y ∧
    h-y ≤ 2*q-1-u := by
  dsimp
  constructor <;> [linarith; constructor <;> linarith]

theorem window_parameter {d u : ℝ} (hd : 0 ≤ d) (hl : d < u) :
    (∃ w : ℝ, 0 ≤ w ∧ w ≤ d ∧ d+w < u ∧
      2*d+4*u-17/64-25*w/32 < 0) ↔
    u < 17/256-39*d/128 ∧ u < (17/2-89*d)/103 := by
  constructor
  · rintro ⟨w,_,hw,h,g⟩
    constructor <;> linarith
  · rintro ⟨h1,h2⟩
    by_cases h : 2*d+4*u-17/64 < 0
    · exact ⟨0, by linarith, by linarith, by linarith, by linarith⟩
    let a := (2*d+4*u-17/64)*32/25
    refine ⟨(a+min d (u-d))/2, ?_, ?_, ?_, ?_⟩
    all_goals dsimp [a]; rw [min_def]; split <;> linarith

theorem shifted_budget {q d u w y h b : ℝ}
    (hq : 2*q-1 ≤ d) (hd : d ≤ 17/384)
    (hw : 0 ≤ w) (hwd : w ≤ d) (hu : u ≤ 1/16)
    (h0 : 0 ≤ y) (hy : y ≤ 2*u+1/8) (hh : h ≤ 2*q-1+y/2+1/16) :
    let θ : ℝ := 7/32
    let v := 2*q-1+2*y
    2*h-q < -0.05 ∧
      2*(h+y-q)+θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-w-2*y) +
      b*w+max 0 (θ*(v-w)-h) ≤ 2*d+4*u-17/64-w+b*w := by
  dsimp
  rw [max_eq_right (show (0 : ℝ) ≤ 1/2-2*y by linarith)]
  simp only [max_add, add_max, max_le_iff]
  repeat' first | apply And.intro | linarith

theorem paired_examples {u y : ℝ} :
    (u ≤ 0.06058 → 2*0.02+4*u-17/64-0.02+0.164*0.02 < 0) ∧
    (y ≤ 0.244 → 2*0.02+4*((y-1/8)/2)-17/64-0.02+7/32*0.02 < 0) ∧
    (u ≤ 1/16 → 2*0.014+4*u-17/64-0.014+0.113*0.014 < 0) ∧
    (y ≤ 0.248 → 2*0.014+4*((y-1/8)/2)-17/64-0.014+7/32*0.014 < 0) := by
  refine ⟨?_,?_,?_,?_⟩ <;> intro <;> linarith

#print axioms paired_shapes
#print axioms window_shift
#print axioms window_parameter
#print axioms shifted_budget
#print axioms paired_examples
end B33
