import Mathlib

namespace B33

theorem mb_x (S h d e η : ℝ) :
    1-h-3*(S+1/8-d-e)+d+e-2*η =
    1-h-3*(S+1/8)+4*d-2*η+4*e := by
  ring

theorem mb_y (S h d e η : ℝ) :
    1-h-3*(S+1/16-max d e)+d+e-2*η =
    1-h-3*(S+1/16)+d-2*η+e+3*max d e := by
  ring

theorem mb_below {z e a d : ℝ} (hz : a+z+3*max d z = 0) (he : z ≤ e) :
    e-z ≤ a+e+3*max d e := by
  have hm : max d z ≤ max d e := max_le_max_left d he
  linarith

theorem mb_weak {B e z c : ℝ} (hb : 0 ≤ B)
    (hc : z ≤ e → e-z ≤ c) (hle : c ≤ B) : e-z ≤ B := by
  rcases le_total z e with h|h
  · exact (hc h).trans hle
  · linarith

theorem mb_sign {z : ℝ} (hl : 0 < z) (hu : z ≤ 0.004975) :
    16-1/(1/16-z) < 0 ∧ 11 < 16-1/(4*(1/16-z)) ∧
    0 < 16*z ∧ 16*z < 0.08 := by
  have hp : 0 < 1/16-z := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [sub_neg, lt_div_iff₀ hp]
    linarith
  · have h : 1/(4*(1/16-z)) < 5 :=
      (div_lt_iff₀ (by positivity : 0 < 4*(1/16-z))).2 (by linarith)
    linarith
  · linarith
  · linarith

theorem mb_cancel {z : ℝ} (hz : z < 1/16) :
    (16*z)*16+(1-16*z)*(16-1/(1/16-z)) = 0 := by
  have hp : 1/16-z ≠ 0 := ne_of_gt (sub_pos.mpr hz)
  have hq : (1/16-z)*(1/(1/16-z)) = 1 :=
    mul_one_div_cancel hp
  linear_combination -16 * hq

theorem mb_weight (e B z : ℝ) :
    16*z+(1-16*z)*(if e-z ≤ B then 1 else 0) =
      if e-z ≤ B then 1 else 16*z := by
  split <;> ring

theorem mb_example {η : ℝ} (hl : 0 < η) (hu : η < 0.00001) :
    let d : ℝ := 0.001
    let S : ℝ := 0.20225
    let h : ℝ := 0.21
    let z : ℝ := 0.00025+2*η
    0 < z ∧ z < d ∧ d < S-0.2006-(0.0005+d)/3 ∧
    S+2*d < h ∧ S < 0.21055-0.0005-2*d ∧
    1-h-3*(S+1/16-max d z)+d+z-2*η = 0 := by
  dsimp
  rw [max_eq_left (by linarith : 0.00025+2*η ≤ 0.001)]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33
#print axioms B33.mb_x
#print axioms B33.mb_y
#print axioms B33.mb_below
#print axioms B33.mb_weak
#print axioms B33.mb_sign
#print axioms B33.mb_cancel
#print axioms B33.mb_weight
#print axioms B33.mb_example
