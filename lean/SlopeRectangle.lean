import Mathlib
namespace B33
open Finset

theorem rect_lattice {k x M l : ℤ} (hl : l ≠ 0) :
    l*M ∣ l*x-l*k ↔ ∃ y : ℤ, k = x+M*y := by
  constructor
  · rintro ⟨t, ht⟩
    refine ⟨-t, mul_left_cancel₀ hl ?_⟩
    linear_combination -ht
  · rintro ⟨y, rfl⟩
    exact ⟨-y, by ring⟩

theorem rect_change {K : Type*} [Field K] {a M x h y : K}
    (hx : x+M*h ≠ 0) :
    a*(x+M*y)/(x+M*h) = a + (a*M/(x+M*h))*(y-h) := by
  field_simp
  ring

theorem rect_distinct {K : Type*} [Field K] {a M x z h : K}
    (ha : a ≠ 0) (hm : M ≠ 0) (hh : h ≠ 0)
    (hx : x+M*h ≠ 0) :
    a*x/(x+M*h) ≠ a ∧ (a*M/x = a*M/z → x = z) := by
  constructor
  · intro he
    apply mul_ne_zero (mul_ne_zero ha hm) hh
    linear_combination -((div_eq_iff hx).mp he)
  · intro he
    rw [div_eq_mul_inv, div_eq_mul_inv] at he
    exact inv_injective (mul_left_cancel₀ (mul_ne_zero ha hm) he)

theorem rect_fourth {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    {z F : ℝ} (h : z^2 ≤ (∑ i ∈ s, a i) * F^2) :
    z^4 ≤ s.card * (∑ i ∈ s, a i^2) * F^4 := by
  have t : (∑ i ∈ s, a i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, a i^2 := by
    simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
      sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  calc
    z^4 = (z^2)^2 := by ring
    _ ≤ ((∑ i ∈ s, a i)*F^2)^2 := pow_le_pow_left₀ (sq_nonneg _) h 2
    _ = (∑ i ∈ s, a i)^2 * F^4 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right t (by positivity)

theorem rect_budget {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    let x := 2*q-t-2+0.01
    let y := q-j-2
    let u := x-2
    x > 56 ∧ y > 71.99 ∧ u > 54 ∧
    q/2-y < -29.49 ∧ (0.01 : ℝ)+(9-29.49)/4 < -5.11 ∧
    0.01+(29+q-u-y)/2 < -5.9 ∧ t-q-2*j < 5.01 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms rect_lattice
#print axioms rect_change
#print axioms rect_distinct
#print axioms rect_fourth
#print axioms rect_budget
end B33
