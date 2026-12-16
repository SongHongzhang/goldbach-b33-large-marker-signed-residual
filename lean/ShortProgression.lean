import Mathlib

namespace B33

open Finset

theorem sp_weight {ι : Type*} (S : Finset ι) (g b : ι → ℝ)
    (hg : ∀ i ∈ S, 0 < g i) :
    (∑ i ∈ S, b i)^2 ≤ (∑ i ∈ S, g i) * ∑ i ∈ S, (b i)^2 / g i := by
  let m := ∑ i ∈ S, b i
  let w := ∑ i ∈ S, g i
  rcases S.eq_empty_or_nonempty with h | h
  · simp [h]
  have hw : 0 < w := sum_pos hg h
  have hx : 0 ≤ ∑ i ∈ S, (w^2 * (b i ^ 2 / g i) - 2*m*w*b i + m^2*g i) := by
    apply sum_nonneg
    intro i hi
    have hi' := hg i hi
    rw [show w^2 * (b i ^ 2 / g i) - 2*m*w*b i + m^2*g i =
      (w*b i - m*g i)^2/g i by field_simp; ring]
    exact div_nonneg (sq_nonneg _) hi'.le
  simp_rw [sum_add_distrib, sum_sub_distrib, ← mul_sum] at hx
  change 0 ≤ w^2 * _ - 2*m*w*m + m^2*w at hx
  apply le_of_mul_le_mul_left _ hw
  change w*m^2 ≤ w*(w*_)
  linarith

theorem sp_cover (l d y z : ℝ) (hd : d ≠ 0) :
    (l/d+1)*(1+d*l*y+l*z) =
    l/d + 1 + l^2*y + d*l*y + l^2*z/d + l*z := by
  field_simp
  ring

theorem sp_lift (D l t θ k w : ℝ) (hl : l ≠ 0) :
    l*(D*((t+k)/l)-θ-w) = D*t-l*θ+(D*k-l*w) := by
  field_simp
  ring

theorem sp_scale (a b f s X L Z : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hs : 0 < s) (hx : 0 < X) (hl : 0 < L) :
    (a*b*f/s)*(X/a)^2*(L/b)*Z/(X*L)^2 = f*Z/(s*a*L) := by
  field_simp

theorem sp_residue (a b s X L : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hs : 0 < s) (hx : 0 < X) (hl : 0 < L) :
    (a*b/s)*(X/a)^2*(L/b)^2/(X*L)^2 = 1/(a*b*s) := by
  field_simp

theorem sp_budget (r h : ℝ) (hr : 1/3 ≤ r) (hr' : r ≤ 11/24)
    (defh : h = max (1/3) (3*r/4+3/64)) :
    1/3 ≤ h ∧ h ≤ r ∧ 1-2*h ≤ h ∧ r-h ≤ 13/48-(1-h)/3 ∧
    r-h < 1/10 ∧ r-h ≤ h ∧ 1/3+15/16-1-1/8 > (1:ℝ)/10 := by
  rcases le_total (1/3) (3*r/4+3/64) with h1 | h1
  · rw [max_eq_right h1] at defh
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rw [max_eq_left h1] at defh
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem sp_example : max (1/3 : ℝ) (3*(2/5)/4+3/64) = 111/320 ∧
    max (1/3 : ℝ) (3*(55/144)/4+3/64) = 1/3 := by
  norm_num [max_def]

end B33
#print axioms B33.sp_weight
#print axioms B33.sp_cover
#print axioms B33.sp_lift
#print axioms B33.sp_scale
#print axioms B33.sp_residue
#print axioms B33.sp_budget
#print axioms B33.sp_example
