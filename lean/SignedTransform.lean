import Mathlib

namespace B33
open Finset

theorem parity_twists (a b u v ε : ℂ) :
    a*u + b*ε*v = (a+b)/2*(u+ε*v) + (a-b)/2*(u-ε*v) := by ring

theorem leading_difference (a b c x y z : ℂ) :
    (a+x)*(c+y) - (a+b)*(c+z) = a*(y-z) + x*(c+y) - b*(c+z) := by
  ring

open Complex in
theorem gamma_pair_factor (s κ : ℂ) :
    (Gamma ((s+κ)/2))⁻¹ * (Gamma ((s-κ)/2))⁻¹ =
    (s^2-κ^2) * ((Gamma ((s+κ)/2+1))⁻¹ * (Gamma ((s-κ)/2+1))⁻¹ / 4) := by
  rw [one_div_Gamma_eq_self_mul_one_div_Gamma_add_one ((s+κ)/2),
      one_div_Gamma_eq_self_mul_one_div_Gamma_add_one ((s-κ)/2)]
  ring

open Complex in
theorem gamma_pair_entire (κ : ℂ) :
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ ∀ s : ℂ,
      (Gamma ((s+κ)/2))⁻¹ * (Gamma ((s-κ)/2))⁻¹ = (s^2-κ^2)*g s := by
  refine ⟨fun s => (Gamma ((s+κ)/2+1))⁻¹ * (Gamma ((s-κ)/2+1))⁻¹ / 4, ?_,
    fun s => gamma_pair_factor s κ⟩
  exact ((differentiable_one_div_Gamma.comp
    (show Differentiable ℂ (fun s : ℂ => (s+κ)/2+1) by fun_prop)).mul
      (differentiable_one_div_Gamma.comp
        (show Differentiable ℂ (fun s : ℂ => (s-κ)/2+1) by fun_prop))).div_const _

theorem short_dual_log {d h y q j : ℝ} (hh : h ≤ d) (hy : d-h ≤ y-q)
    (hj : j ≤ y) :
    0.39*(j-y) + min ((q-j)/2) ((d-h)/2) ≤ 0 := by
  rcases le_total ((q-j)/2) ((d-h)/2) with h1 | h1
  · rw [min_eq_left h1]
    linarith
  · rw [min_eq_right h1]
    linarith

theorem large_gcd_budget {u h : ℝ} (hu : u ≤ 17/64) (hh : h ≤ 3/16) :
    let E := (1+h)/2+u+max 0 (u-1/4)/2-0.8203125
    E-h/2 ≤ -3/64 ∧ E+h-u ≤ -1/32 ∧ E-25/64*h ≤ -0.026 := by
  dsimp
  rcases le_total 0 (u-1/4) with h1 | h1
  · rw [max_eq_right h1]
    constructor
    · linarith
    constructor <;> linarith
  · rw [max_eq_left h1]
    constructor
    · linarith
    constructor <;> linarith

theorem final_cost_identity (u h v : ℝ) :
    (h-1)/2 + 1.5*u + max 0 ((u-h-v)/2) =
      max ((h-1)/2+1.5*u) (2*u-0.5-v/2) := by
  rw [add_max, add_zero]
  congr 1
  ring

end B33

#print axioms B33.parity_twists
#print axioms B33.leading_difference
#print axioms B33.gamma_pair_factor
#print axioms B33.gamma_pair_entire
#print axioms B33.short_dual_log
#print axioms B33.large_gcd_budget
#print axioms B33.final_cost_identity
