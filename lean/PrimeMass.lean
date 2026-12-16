import Mathlib

namespace B33
open Finset

theorem mass_transfer {ι : Type*} (s : Finset ι) (f g : ι → ℝ)
    {u c : ℝ} (hu : 0 ≤ u) (hc : 0 ≤ c)
    (h1 : 2*c ≤ ∑ i ∈ s, g i)
    (h2 : (∑ i ∈ s, (f i - u)^2) * (∑ i ∈ s, (g i)^2) ≤ (u*c)^2) :
    u*c ≤ ∑ i ∈ s, f i * g i := by
  have h := (sum_mul_sq_le_sq_mul_sq s (fun i => f i - u) g).trans h2
  simp only [sub_mul, sum_sub_distrib, ← mul_sum] at h
  have hl := mul_le_mul_of_nonneg_left h1 hu
  by_contra! hlt
  have hneg : (∑ i ∈ s, f i * g i) - u * ∑ i ∈ s, g i < -(u*c) := by
    linarith
  have hmul := mul_pos (sub_pos.mpr hneg) (show 0 < u*c -
      ((∑ i ∈ s, f i * g i) - u * ∑ i ∈ s, g i) by
      linarith [mul_nonneg hu hc])
  nlinarith

theorem mass_variance {N t P E c : ℝ} (hN : 0 < N)
    (he : 0 ≤ E) (h2 : t ≤ N) (hv : E ≤ c^2*P^2) :
    E/N*t ≤ (P/N*(c*N))^2 := by
  rw [show P/N*(c*N) = c*P by field_simp, mul_pow]
  exact le_trans (by simpa [hN.ne'] using
    mul_le_mul_of_nonneg_left h2 (div_nonneg he hN.le) : E/N*t ≤ E) hv

theorem mass_small {y r q j z : ℝ} (hy : y = 112) (hr : r = 96)
    (hq : q = 85) (hj : j = 11) (hz : z = 32) :
    2*r+y-(r+2*y) = -16 ∧ j+2*q+y-(r+2*y) = -27 ∧
    2*j < z ∧ q+2*z+2*(y-z)-(r+2*y) = -11 := by
  repeat' constructor
  all_goals linarith

theorem mass_nonhit {v u : ℝ} (hv : 1 ≤ v) (hu : 32 ≤ u) :
    32-v/2-0.1 < u := by linarith

theorem mass_cost {r y : ℝ} (hr : r = 96) (hy : y = 112) :
    r+y-2*r = 16 := by linarith

theorem mass_real (z : ℂ) : 2*z.re^2 = ‖z‖^2 + (z^2).re := by
  rw [Complex.sq_norm, Complex.normSq_apply, pow_two z, Complex.mul_re]
  ring

theorem mass_sides (z : ℝ) :
    2*max z 0 = |z|+z ∧ 2*max (-z) 0 = |z|-z := by
  rcases le_total z 0 with h | h
  · rw [abs_of_nonpos h, max_eq_right h, max_eq_left (neg_nonneg.mpr h)]
    constructor <;> ring
  · rw [abs_of_nonneg h, max_eq_left h, max_eq_right (neg_nonpos.mpr h)]
    constructor <;> ring

#print axioms mass_real
#print axioms mass_sides
#print axioms mass_transfer
#print axioms mass_variance
#print axioms mass_small
#print axioms mass_nonhit
#print axioms mass_cost
end B33
