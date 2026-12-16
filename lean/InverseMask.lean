import Mathlib
namespace B33
open Finset
open scoped ComplexConjugate

theorem inv_pair {G : Type*} [CommGroup G] (A t l v p ξ : G) :
    (A*ξ*l*(t/p)) * (A*ξ⁻¹*v*((A^2)⁻¹/t)) = l*v/p := by
  simp only [div_eq_mul_inv, pow_two, mul_inv_rev]
  rw [show A*ξ*l*(t*p⁻¹)*(A*ξ⁻¹*v*(A⁻¹*A⁻¹*t⁻¹)) = (A*A⁻¹)*(A*A⁻¹)*(ξ*ξ⁻¹)*(t*t⁻¹)*(l*v*p⁻¹) by ac_rfl]
  simp

theorem inv_swap {G : Type*} [CommGroup G] (C : G) :
    Function.Involutive (fun t => C/t) := by
  intro t
  simp

theorem inv_factor {G : Type*} [CommGroup G] [Fintype G]
    (A : G) (χ : G →* ℂ) (W K : G → ℂ) (hχ : ∀ x, χ x * conj (χ x) = 1) :
    (∑ ξ, conj (χ ξ) * ∑ t, W t * K (A*ξ*t)) =
    χ A * (∑ t, W t * χ t) * ∑ z, conj (χ z) * K z := by
  conv_lhs => enter [2, ξ]; rw [mul_sum]
  conv_rhs => lhs; rw [mul_sum]
  rw [sum_comm, sum_mul]
  refine sum_congr rfl fun t _ => ?_
  rw [mul_sum]
  let e : G ≃ G := (Equiv.mulLeft A).trans (Equiv.mulRight t)
  refine Fintype.sum_equiv e _ _ fun ξ => ?_
  change _ = χ A * (W t * χ t) * (conj (χ (A * ξ * t)) * K (A * ξ * t))
  simp only [map_mul]
  linear_combination - (conj (χ ξ) * W t * K (A*ξ*t)) * (hχ A) -
    (χ A * conj (χ A) * conj (χ ξ) * W t * K (A*ξ*t)) * (hχ t)

theorem inv_filter {ι : Type*} [Fintype ι] (π : Equiv.Perm ι)
    (H F D : ι → ℂ) (E T : ℝ) (hT : 0 ≤ T)
    (hd : ∀ i, ‖D i‖ ≤ T)
    (hh : ∀ i, ‖H i - F i * conj (F (π i))‖ ≤ E) :
    ‖∑ i, D i * H i‖ ≤ E * ∑ i, ‖D i‖ + T * ∑ i, ‖F i‖ ^ 2 := by
  have eq : (∑ i, ‖F (π i)‖ ^ 2) = ∑ i, ‖F i‖ ^ 2 :=
    Equiv.sum_comp π (fun i => ‖F i‖^2)
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ i, (E * ‖D i‖ + T * ((‖F i‖^2 + ‖F (π i)‖^2) / 2)) := by
      refine sum_le_sum fun i _ => ?_
      rw [norm_mul]
      have h1 := norm_sub_norm_le (H i) (F i * conj (F (π i)))
      rw [norm_mul, RCLike.norm_conj] at h1
      have a := mul_le_mul_of_nonneg_left (h1.trans (hh i)) (norm_nonneg (D i))
      have b := mul_le_mul_of_nonneg_right (hd i) (by positivity : 0 ≤ ‖F i‖ * ‖F (π i)‖)
      nlinarith [mul_nonneg hT (sq_nonneg (‖F i‖ - ‖F (π i)‖))]
    _ = _ := by
      rw [sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_div, sum_add_distrib, eq]
      ring

theorem inv_budget {q r y : ℝ} (hq : |q-85| ≤ 0.0001)
    (hr : |r-96| ≤ 0.0001) (hy : |y-112| ≤ 0.0003) :
    y-r-q < -68.999 ∧ 68.9+y-r-q < -0.099 ∧ 2*80-q > 74.99 := by
  simp only [abs_le] at *
  constructor
  · linarith
  constructor <;> linarith
#print axioms inv_pair
#print axioms inv_swap
#print axioms inv_factor
#print axioms inv_filter
#print axioms inv_budget
end B33
