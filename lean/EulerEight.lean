import Mathlib

namespace B33

theorem pair_bound (x y : ℝ) : x*y ≤ ((x+y)/2)^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem weighted_eight {a b c t : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : 3*a+4*b+c ≤ 8*t) :
    a^3*b^4*c ≤ t^8 := by
  have h₁ : a^3*c ≤ ((3*a+c)/4)^4 := by
    calc
      _ = a^2*(a*c) := by ring
      _ ≤ a^2*((a+c)/2)^2 :=
        mul_le_mul_of_nonneg_left (pair_bound a c) (sq_nonneg _)
      _ = (a*((a+c)/2))^2 := by ring
      _ ≤ (((a+(a+c)/2)/2)^2)^2 :=
        pow_le_pow_left₀ (by positivity) (pair_bound _ _) _
      _ = _ := by ring
  calc
    _ = b^4*(a^3*c) := by ring
    _ ≤ b^4*((3*a+c)/4)^4 := mul_le_mul_of_nonneg_left h₁ (by positivity)
    _ = (b*((3*a+c)/4))^4 := by ring
    _ ≤ (((b+(3*a+c)/4)/2)^2)^4 :=
      pow_le_pow_left₀ (by positivity) (pair_bound _ _) _
    _ = ((b+(3*a+c)/4)/2)^8 := by ring
    _ ≤ _ := pow_le_pow_left₀ (by positivity) (by linarith) _

noncomputable def distSq (ρ θ : ℝ) := 1 + ρ^2 - 2*ρ*Real.cos θ

theorem distSq_nonneg {ρ : ℝ} (h : 0 ≤ ρ) (θ : ℝ) : 0 ≤ distSq ρ θ := by
  unfold distSq
  nlinarith [sq_nonneg (1-ρ), mul_le_mul_of_nonneg_left (Real.cos_le_one θ) h]

theorem euler_local {ρ : ℝ} (h : 0 ≤ ρ) (θ : ℝ) :
    distSq ρ 0 ^ 3 * distSq ρ θ ^ 4 * distSq ρ (2*θ) ≤ (1+ρ^2)^8 := by
  apply weighted_eight (distSq_nonneg h _) (distSq_nonneg h _) (distSq_nonneg h _)
  unfold distSq
  rw [Real.cos_zero, Real.cos_two_mul]
  linarith [mul_nonneg h (sq_nonneg (1+Real.cos θ))]

theorem euler_finite {ι : Type*} (s : Finset ι) (ρ θ : ι → ℝ)
    (h : ∀ p ∈ s, 0 ≤ ρ p) :
    (∏ p ∈ s, distSq (ρ p) 0)^3 *
    (∏ p ∈ s, distSq (ρ p) (θ p))^4 *
    (∏ p ∈ s, distSq (ρ p) (2*θ p)) ≤ (∏ p ∈ s, (1+(ρ p)^2))^8 := by
  simp only [← Finset.prod_pow, ← Finset.prod_mul_distrib]
  refine Finset.prod_le_prod₀ (fun p hp => ?_) (fun p hp => euler_local (h p hp) _)
  exact mul_nonneg (mul_nonneg (pow_nonneg (distSq_nonneg (h p hp) _) _)
    (pow_nonneg (distSq_nonneg (h p hp) _) _)) (distSq_nonneg (h p hp) _)

end B33

#print axioms B33.pair_bound
#print axioms B33.weighted_eight
#print axioms B33.distSq_nonneg
#print axioms B33.euler_local
#print axioms B33.euler_finite
