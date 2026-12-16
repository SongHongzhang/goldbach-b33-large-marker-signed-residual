import Mathlib

namespace B33

theorem ans_degree (m b d j : ℕ) (hb : 0 < b) (hj : m ≤ j) :
    b+d+j ≠ m := by omega

theorem ans_moments (h : ℕ) (I c : ℕ → ℂ) (h0 : I 0 = 0)
    (step : ∀ j < h, I (j+1) = c j * I j) : I h = 0 := by
  induction h with
  | zero => exact h0
  | succ h ih =>
    rw [step h (by omega), ih (fun j hj => step j (by omega)), mul_zero]

theorem ans_diff (s x : ℂ) :
    -(x+Complex.I*s)/2 + (x-Complex.I*s)/2 = -Complex.I*s ∧
    -(x+Complex.I*s)/2 - (x-Complex.I*s)/2 = -x := by
  constructor <;> ring

theorem ans_ratio (x t T : ℂ) (ht : t ≠ 0) :
    -4*x^2*(T^2+x^2)^2/t^4 =
    -4*x^2*((1+(T-t)/t)^2+(x/t)^2)^2 := by
  field_simp
  ring

theorem ans_taylor (u v : ℂ) :
    ((1+u)^2+v^2)-1 = 2*u+u^2+v^2 := by ring

theorem ans_angle (b d q : ℝ) :
    b+d/2 - (b-d/2) + 3*q = d+3*q ∧ b+d/2+(b-d/2) = 2*b := by
  constructor <;> ring

theorem ans_jac (a b : ℝ) :
    (a+b/2)*1-(a-b/2)*1=b ∧
    |(1:ℝ)*(-1/2)-1*(1/2)|=1 := by
  constructor
  · ring
  · norm_num

theorem ans_margin (δ : ℚ) (hk : ℚ) (hp : 0 < δ) (hd : δ < 1) (hh : 130 ≤ 2*hk*δ) :
    5*((27:ℚ)-δ) > 130 ∧ 2*(hk-1)*δ > 128 ∧
    (27:ℚ)+2*(27-1.9)-1.9-0.07-128 < -50 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.ans_degree
#print axioms B33.ans_moments
#print axioms B33.ans_diff
#print axioms B33.ans_ratio
#print axioms B33.ans_taylor
#print axioms B33.ans_angle
#print axioms B33.ans_jac
#print axioms B33.ans_margin
