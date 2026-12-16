import Mathlib

namespace B33
open Finset ArithmeticFunction

theorem sp_interval {a g η : ℝ} (ha : 0 ≤ a) (hu : a ≤ 0.004975)
    (hg : 0 ≤ g) (ht : g ≤ η) (he : η ≤ 0.000001) :
    a+g ≤ 0.005 ∧ 0.05255 < (11/12)*(1/16-a-g) ∧
    (11/12)*(1/16-a-g) < 0.0574 ∧ 0.0574 < 1/16-a-g ∧
    a+η+0.0574 ≤ 1/16 := by
  constructor <;> [linarith; exact ⟨by linarith, by linarith, by linarith, by linarith⟩]

theorem sp_relative {c u e : ℝ} (hc : 0 < c) (he : |c-u| ≤ e)
    (hu : c/2 ≤ u) : |c/u-1| ≤ 2*e/c := by
  have hp : 0 < u := by linarith
  rw [div_sub_one hp.ne', abs_div, abs_of_pos hp]
  apply (div_le_div_iff₀ hp hc).mpr
  have : 0 ≤ e := (abs_nonneg _).trans he
  nlinarith [mul_le_mul_of_nonneg_right he hc.le]

theorem sp_constant {ι : Type*} (I : Finset ι) (u : ι → ℝ) (c : ℝ)
    (h : ∑ i ∈ I, u i ≠ 0) :
    (∑ i ∈ I, (c/(∑ j ∈ I, u j))*u i) = c := by
  rw [← mul_sum, div_mul_cancel₀ _ h]

theorem sp_zero (s : ℕ) (c w : ℝ) (u : ℕ → ℝ)
    (hu : ∀ g ∈ s.divisors, u g ≠ 0) :
    w * (∑ g ∈ s.divisors, (moebius g : ℝ) * (c / u g * u g)) =
    if s = 1 then w*c else 0 := by
  have h : ∑ g ∈ s.divisors, moebius g = if s = 1 then (1 : ℤ) else 0 := by
    rw [← coe_mul_zeta_apply, moebius_mul_coe_zeta, ArithmeticFunction.one_apply]
  have e : (∑ g ∈ s.divisors, (moebius g : ℝ)) = if s = 1 then 1 else 0 := by
    exact_mod_cast h
  rw [sum_congr (s₁ := s.divisors) (s₂ := s.divisors) rfl
    (g := fun g => (moebius g : ℝ) * c)
    (fun g hg => congrArg ((moebius g : ℝ) * ·) (div_mul_cancel₀ c (hu g hg)))]
  rw [← sum_mul, e]
  split <;> simp

theorem sp_support {g j : ℕ} (h : ¬ g ∣ j) (f : ℕ → ℝ) :
    (∑ d ∈ j.divisors, if g ∣ d then (moebius (j/d) : ℝ) * f d else 0) = 0 := by
  exact sum_eq_zero fun d hd => ite_eq_right fun e => h (e.trans (Nat.mem_divisors.mp hd).1)

theorem sp_jump {c u v x d : ℝ} (h : u ≠ 0) (h' : u + v ≠ 0) :
    c/(u+v)*(x+d) - c/u*x = c*(u*d-v*x)/(u*(u+v)) := by
  field_simp
  ring

theorem sp_columns {x y u v z : ℝ} (h : x+y=u+v) :
    z*x - (1-z)*y = (x-u) + z*u - (1-z)*v := by
  linear_combination (z-1)*h

end B33

#print axioms B33.sp_interval
#print axioms B33.sp_relative
#print axioms B33.sp_constant
#print axioms B33.sp_zero
#print axioms B33.sp_support
#print axioms B33.sp_jump
#print axioms B33.sp_columns
