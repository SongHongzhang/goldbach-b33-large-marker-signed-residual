import Mathlib

namespace B33
open Finset

/-- The three pairings of the four entries in an additive rectangle. -/
theorem corner_pairs {K : Type*} [Field K] (ht : (2 : K) ≠ 0)
    (a b c d : K) :
    ((a-c = a-d ∧ b-c = b-d) ∨
     (a-c = b-c ∧ a-d = b-d) ∨
     (a-c = b-d ∧ a-d = b-c)) ↔ a = b ∨ c = d := by
  constructor
  · rintro (⟨h,_⟩|⟨h,_⟩|⟨h,k⟩)
    · right; linear_combination -h
    · left; linear_combination h
    · left
      apply sub_eq_zero.mp
      exact (mul_eq_zero.mp (show (2:K)*(a-b) = 0 by linear_combination h + k)).resolve_left ht
  · rintro (rfl|rfl) <;> simp

/-- Two applications of Cauchy in a real bilinear form. -/
theorem corner_cauchy {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (a : ι → ℝ) (b : κ → ℝ) (K : ι → κ → ℝ) :
    (∑ i ∈ s, a i * ∑ j ∈ t, b j * K i j)^4 ≤
      (∑ i ∈ s, (a i)^2)^2 * (∑ j ∈ t, (b j)^2)^2 *
      (∑ j ∈ t, ∑ l ∈ t, (∑ i ∈ s, K i j * K i l)^2) := by
  let G := fun j l => ∑ i ∈ s, K i j * K i l
  have he : (∑ i ∈ s, (∑ j ∈ t, b j * K i j)^2) =
      ∑ p ∈ t ×ˢ t, (b p.1 * b p.2) * G p.1 p.2 := by
    rw [sum_product]
    simp_rw [sq, sum_mul, mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro j _
    rw [sum_comm]
    apply sum_congr rfl
    intro l _
    dsimp [G]
    rw [mul_sum]
    exact sum_congr rfl (fun i _ => by ring)
  have hb : (∑ p ∈ t ×ˢ t, (b p.1 * b p.2)^2) = (∑ j ∈ t, (b j)^2)^2 := by
    rw [sum_product, sq (∑ j ∈ t, (b j)^2)]
    simp_rw [mul_pow, sum_mul, mul_sum]
  have hx := sum_mul_sq_le_sq_mul_sq s a (fun i => ∑ j ∈ t, b j * K i j)
  have hy := sum_mul_sq_le_sq_mul_sq (t ×ˢ t) (fun p => b p.1 * b p.2)
    (fun p => G p.1 p.2)
  rw [hb, ← he, sum_product] at hy
  rw [show (4:ℕ) = 2*2 by decide, pow_mul, mul_assoc]
  refine le_trans (pow_le_pow_left₀ (sq_nonneg _) hx 2) ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left hy (sq_nonneg _)

theorem corner_expand {ι : Type*} (s : Finset ι) (f g : ι → ℝ) :
    (∑ i ∈ s, f i * g i)^2 =
      ∑ i ∈ s, ∑ k ∈ s, f i * g i * f k * g k := by
  simp_rw [sq, sum_mul, mul_sum, mul_assoc]

theorem corner_budget {a q j u v ε : ℝ}
    (hq : 7/16 ≤ q) (hq' : q ≤ 1/2) (hj : j ≤ 1/16)
    (he : 0 < ε) (he' : ε ≤ 1/1000)
    (h₁ : 5*a/2+q ≤ 31/16-2*ε) (h₂ : 3*a+10*q ≤ 103/16-4*ε)
    (h₃ : 160*a+312*q ≤ 237-128*ε)
    (hu : v ≤ u) (hs : u+v=q) (hv : max (1/100) (a+q-1+ε) ≤ v) :
    let b := max (1/100) (a+q-1+ε)
    let w := if u+j ≤ 1-a-ε then u+j else u
    let h := a+q+j-1
    let E := 2*h+q+j-w/2-a
    a ≤ 3/5 ∧ 4*b < 7/16 ∧ 3*a/2+b+j ≤ 1-ε ∧
    q/2+j ≤ w ∧ a+w-1 ≤ -ε ∧ 2*h-w ≤ -1/40 ∧
    E-h/4 ≤ -ε ∧ E-w/8 ≤ -ε ∧ E-(w/2+2*(q+j-w)-a)/4 ≤ -ε := by
  dsimp only
  have hmax := le_trans (le_max_right _ _) hv
  have hb : max (1/100) (a+q-1+ε) ≤ 3/40 := by apply max_le <;> linarith
  have hI : 3*a/2+max (1/100) (a+q-1+ε)+j ≤ 1-ε := by
    rcases le_total (1/100 : ℝ) (a+q-1+ε) with h|h
    · rw [max_eq_right h]; linarith
    · rw [max_eq_left h]; linarith
  refine ⟨by linarith, by linarith, hI, ?_⟩
  split <;> refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem corner_wedge {α q : ℝ} (hq : 7/16 ≤ q) (hu : q ≤ 0.48)
    (hp : α+q ≤ 1.0025) :
    let a := α + max 0 (2*q-15/16)
    5*a/2+q < 31/16 ∧ 3*a+10*q < 103/16 ∧ 160*a+312*q < 237 := by
  dsimp only
  rcases le_total (0:ℝ) (2*q-15/16) with h|h
  · rw [max_eq_right h]; refine ⟨?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h]; refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.corner_pairs
#print axioms B33.corner_cauchy
#print axioms B33.corner_expand
#print axioms B33.corner_budget
#print axioms B33.corner_wedge
