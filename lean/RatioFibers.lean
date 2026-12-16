import Mathlib

namespace B33
open Finset

theorem rf_swap {G : Type*} [Group G] (x s : G) :
    (s⁻¹ * (s*x), (s⁻¹)⁻¹) = (x,s) := by simp

theorem rf_character {G : Type*} [CommGroup G] (χ : G →* ℂˣ)
    (x s : G) :
    χ (s*x) = χ s * χ x ∧ χ s * χ s⁻¹ = 1 := by
  simp

theorem rf_energy {ι : Type*} (s : Finset ι) (x y : ι → ℝ)
    {b : ℝ} (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    (h : ∀ i ∈ s, x i ≤ b ∨ y i ≤ b) :
    ∑ i ∈ s, x i * y i ≤ b * ((∑ i ∈ s, x i) + ∑ i ∈ s, y i) := by
  rw [← sum_add_distrib, mul_sum]
  refine sum_le_sum ?_
  intro i hi
  rcases h i hi with hi' | hi'
  · have hb := (hx i hi).trans hi'
    nlinarith [mul_le_mul_of_nonneg_right hi' (hy i hi),
      mul_nonneg hb (hx i hi)]
  · have hb := (hy i hi).trans hi'
    nlinarith [mul_le_mul_of_nonneg_left hi' (hx i hi),
      mul_nonneg hb (hy i hi)]

theorem rf_gram {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    {A B : ℝ} (ha : ∑ i ∈ s, a i ^ 2 ≤ A)
    (hb : ∑ i ∈ s, b i ^ 2 ≤ B) :
    (∑ i ∈ s, a i * b i)^2 ≤ A * B := by
  exact (sum_mul_sq_le_sq_mul_sq s a b).trans
    (mul_le_mul ha hb (by positivity) ((by positivity : 0 ≤ ∑ i ∈ s, a i ^ 2).trans ha))

theorem rf_budget {q j t w z : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    let h := q-j
    let n := w+2*j+2*q-t+z
    let m := n+j
    n > h+0.7 ∧ h+m < 4*h-n-49 ∧
      z+2*h-2*n < -6.79 ∧
      z+32.3+(h+m-3*n)/2 < -5.19 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms rf_swap
#print axioms rf_character
#print axioms rf_energy
#print axioms rf_gram
#print axioms rf_budget
end B33
