import Mathlib

namespace B33

open Finset

theorem tilt_kernel {ι κ : Type*} (S : Finset ι) (T : Finset κ)
    (w : κ → ℝ) (f : ι → κ → ℝ) :
    (∑ i ∈ S, ∑ j ∈ S, ∑ k ∈ T, w k * f i k * f j k) =
      ∑ k ∈ T, w k * (∑ i ∈ S, f i k)^2 := by
  simp_rw [sq, ← mul_assoc, mul_sum, sum_mul]
  rw [sum_comm (s := T)]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun k _ => sum_congr rfl fun j _ => by ring

theorem tilt_local (u : ℝ) :
    (1-u) - 1 = -u ∧ (1-u) - (1-u) = 0 := by constructor <;> ring

theorem integer_tilt_bound {x w y : ℝ} (hx : 1 ≤ |x|) (hw : 0 < w)
    (h : 1 ≤ w ∨ 1 ≤ w*y) : |x| ≤ w*x^2 + max y 0 := by
  have hxx : |x| ≤ x^2 := by nlinarith [sq_abs x]
  rcases h with h|h
  · nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg x), le_max_right y 0]
  · apply le_of_mul_le_mul_left _ hw
    have k := mul_le_mul_of_nonneg_left (le_max_left y 0) hw.le
    nlinarith [sq_nonneg (w*|x|-1/2), congrArg (fun a : ℝ => w^2*a) (sq_abs x)]

theorem normalized_exponents (b u : ℝ) (hb : b * Real.log 2 = 1)
    (hp : 0 < b) (hu : u=b/2) :
    2*u-1-b*Real.log u = b-b*Real.log b ∧
    b-b*Real.log b = 1-(1-b+b*Real.log b) := by
  rw [hu, Real.log_div hp.ne' (by norm_num)]
  constructor <;> nlinarith

theorem smooth_shift {g d T : ℝ} (hd : 0 < d) (ht : 0 ≤ T) (h : d ≤ g) :
    T / g ≤ T / d := div_le_div_of_nonneg_left ht hd h

theorem new_budget :
    (0.015:ℝ)+0.0035*0.7+2*(1-0.015)*0.005+0.010*5.4 < 0.084 ∧
    (0.0155:ℝ)+2*0.005+0.010*5.4 < 0.084 := by norm_num

#print axioms tilt_kernel
#print axioms tilt_local
#print axioms integer_tilt_bound
#print axioms normalized_exponents
#print axioms smooth_shift
#print axioms new_budget
end B33
