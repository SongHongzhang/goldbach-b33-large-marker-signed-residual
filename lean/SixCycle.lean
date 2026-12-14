import Mathlib

namespace B33
open Finset

theorem transpose_pairing {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (K : ι → κ → ℝ) (f : ι → ℝ) (g : κ → ℝ) :
    (∑ i ∈ s, f i * ∑ j ∈ t, K i j * g j) =
    ∑ j ∈ t, g j * ∑ i ∈ s, K i j * f i := by
  simp_rw [mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

theorem cubic_from_two {u v w b : ℝ} (hu : 0 ≤ u) (hw : 0 ≤ w)
    (h₁ : u^2 ≤ b*v) (h₂ : v^2 ≤ u*w) :
    u^3 ≤ b^2*w := by
  rcases hu.eq_or_lt with h|h
  · subst u
    simp only [zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true]
    positivity
  · apply le_of_mul_le_mul_left _ h
    calc
      u*u^3 = (u^2)^2 := by ring
      _ ≤ (b*v)^2 := pow_le_pow_left₀ (sq_nonneg _) h₁ 2
      _ = b^2*v^2 := by ring
      _ ≤ b^2*(u*w) := mul_le_mul_of_nonneg_left h₂ (sq_nonneg _)
      _ = u*(b^2*w) := by ring

/-- The squared entries of K times its transpose times K
    give a sixth moment for arbitrary real coefficients. -/
theorem six_cycle {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (K : ι → κ → ℝ) (a : ι → ℝ) (b : κ → ℝ) :
    let D := fun i j => ∑ l ∈ t, K i l * ∑ k ∈ s, K k l * K k j
    (∑ i ∈ s, a i * ∑ j ∈ t, K i j * b j)^6 ≤
      (∑ i ∈ s, (a i)^2)^3 * (∑ j ∈ t, (b j)^2)^3 *
      (∑ i ∈ s, ∑ j ∈ t, (D i j)^2) := by
  intro D
  let u := fun i => ∑ j ∈ t, K i j * b j
  let v := fun j => ∑ i ∈ s, K i j * u i
  let w := fun i => ∑ j ∈ t, K i j * v j
  let B := ∑ j ∈ t, (b j)^2
  let U := ∑ i ∈ s, (u i)^2
  let V := ∑ j ∈ t, (v j)^2
  let W := ∑ i ∈ s, (w i)^2
  have h₁ : U^2 ≤ B*V := by
    have h : U = ∑ j ∈ t, b j * v j := by
      simp only [U, sq]
      exact transpose_pairing s t K u b
    rw [h]
    exact sum_mul_sq_le_sq_mul_sq t b v
  have h₂ : V^2 ≤ U*W := by
    have h : V = ∑ i ∈ s, u i * w i := by
      simp only [V, sq]
      exact (transpose_pairing s t K u v).symm
    rw [h]
    exact sum_mul_sq_le_sq_mul_sq s u w
  have hw (i : ι) : w i = ∑ j ∈ t, b j * D i j := by
    dsimp only [w,v,u,D]
    simp_rw [mul_sum]
    rw [sum_comm (s := t) (t := t) (f := fun j l => ∑ k ∈ s,
      b j * (K i l * (K k l * K k j)))]
    apply sum_congr rfl
    intro l _
    rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  have hj : W ≤ B * ∑ i ∈ s, ∑ j ∈ t, (D i j)^2 := by
    dsimp only [W]
    rw [mul_sum]
    apply sum_le_sum
    intro i _
    rw [hw]
    exact sum_mul_sq_le_sq_mul_sq t b (D i)
  have h₃ : U^3 ≤ B^2 * W := cubic_from_two
    (sum_nonneg fun _ _ => sq_nonneg _) (sum_nonneg fun _ _ => sq_nonneg _) h₁ h₂
  have h₄ : U^3 ≤ B^3 * ∑ i ∈ s, ∑ j ∈ t, (D i j)^2 := by
    refine le_trans (h₃.trans (mul_le_mul_of_nonneg_left hj (sq_nonneg _))) ?_
    exact le_of_eq (by ring)
  rw [show (6 : ℕ) = 2 * 3 by decide, pow_mul, mul_assoc]
  refine le_trans (pow_le_pow_left₀ (sq_nonneg _) (sum_mul_sq_le_sq_mul_sq s a u) 3) ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left h₄ (by positivity)

/-- At fixed unit slopes the six edges and one vertex recover the cycle. -/
theorem six_recover {K : Type*} [Field K] {a b : K} (ha : a ≠ 0) (hb : b ≠ 0)
    (i j k x y z i' j' k' x' y' z' : K)
    (h₁ : i = i') (h₂ : a*i-b*x = a*i'-b*x') (h₃ : a*j-b*x = a*j'-b*x')
    (h₄ : a*j-b*y = a*j'-b*y') (h₅ : a*k-b*y = a*k'-b*y')
    (h₆ : a*k-b*z = a*k'-b*z') :
    x = x' ∧ j = j' ∧ y = y' ∧ k = k' ∧ z = z' := by
  subst i'
  have hx := mul_left_cancel₀ hb (sub_right_inj.mp h₂)
  subst x'
  have hj := mul_left_cancel₀ ha (sub_left_inj.mp h₃)
  subst j'
  have hy := mul_left_cancel₀ hb (sub_right_inj.mp h₄)
  subst y'
  have hk := mul_left_cancel₀ ha (sub_left_inj.mp h₅)
  subst k'
  have hz := mul_left_cancel₀ hb (sub_right_inj.mp h₆)
  exact ⟨rfl,rfl,rfl,rfl,hz⟩

theorem six_budget {a q w j ε : ℝ} (hmin : q/2+j ≤ w)
    (hj : j ≤ 1/16) (ha : q ≤ a)
    (h₁ : 8*a+29*q ≤ 147/8-12*ε) (h₂ : 28*a+61*q ≤ 355/8-24*ε) :
    let h := a+q+j-1
    let E := 2*h+q+j-w/2-a
    E-h/3 ≤ -ε ∧ E-w/12 ≤ -ε ∧
    E-(w/2+2*(q+j-w)-a)/6 ≤ -ε := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem six_wedge {α q : ℝ} (hq : 7/16 ≤ q) (hu : q ≤ 221/448)
    (hp : α+q ≤ 1.0019) :
    5*α/2+q < 31/16 ∧ 8*α+29*q < 147/8 ∧ 28*α+61*q < 355/8 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.transpose_pairing
#print axioms B33.cubic_from_two
#print axioms B33.six_cycle
#print axioms B33.six_recover
#print axioms B33.six_budget
#print axioms B33.six_wedge
