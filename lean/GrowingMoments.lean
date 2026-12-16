import Mathlib

namespace B33
open Finset

theorem gm_energy {x p u v a : ℝ} (ha : a ≠ 0)
    (h : (1-x^2)*v-2*x*u+a*p = 0) :
    2*p*u + (-2*x*u^2+2*(1-x^2)*u*v)/a = 2*x*u^2/a := by
  field_simp
  linear_combination u*h

theorem gm_variation {a b c d M : ℝ} (ha : |a| ≤ M) (hd : |d| ≤ M) :
    |a*b-c*d| ≤ M*(|b-d|+|a-c|) := by
  rw [show a*b-c*d = a*(b-d)+d*(a-c) by ring, mul_add M]
  apply le_trans (abs_add_le _ _)
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_mul_of_nonneg_right ha (abs_nonneg _))
    (mul_le_mul_of_nonneg_right hd (abs_nonneg _))

theorem gm_ratio {a b e : ℝ} (hb : 0 < b) (h : |a-b| ≤ b*e) :
    |a/b-1| ≤ e := by
  rw [div_sub_one hb.ne', abs_div, abs_of_pos hb, div_le_iff₀ hb, mul_comm e]
  exact h

theorem gm_correction {x y b : ℝ} (h : x ≤ y+b) (hy : y ≤ x/2) : x ≤ 2*b := by
  linarith

theorem gm_positive {a b : ℝ} (h : |b-a| ≤ a/2) (ha : 0 < a) :
    0 < b ∧ b ≤ 3*a/2 := by
  rcases abs_le.mp h with ⟨_,_⟩
  constructor <;> linarith

theorem gm_residue {ι : Type*} (I : Finset ι) (u v : ι → ℂ)
    (m : ℕ) (h : ∀ j ∈ range (m+1), ∑ i ∈ I, u i * v i ^ j = 0)
    (f : ℕ → ℂ) :
    ∑ i ∈ I, u i * (∑ j ∈ range (m+1), f j * v i ^ j) = 0 := by
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_eq_zero fun j hj => ?_
  simp_rw [← mul_assoc, mul_comm (u _) (f j), mul_assoc, ← mul_sum, h j hj, mul_zero]

theorem gm_remainder {ι : Type*} (I : Finset ι) (w e p : ι → ℂ)
    (b : ℝ) (h : ∑ i ∈ I, w i * p i = 0)
    (he : ∀ i ∈ I, ‖e i - p i‖ ≤ b) :
    ‖∑ i ∈ I, w i * e i‖ ≤ (∑ i ∈ I, ‖w i‖) * b := by
  rw [← sub_zero (∑ i ∈ I, w i * e i), ← h, ← sum_sub_distrib, sum_mul]
  apply le_trans (norm_sum_le _ _)
  refine sum_le_sum fun i hi => ?_
  rw [← mul_sub,norm_mul]
  exact mul_le_mul_of_nonneg_left (he i hi) (norm_nonneg _)

theorem gm_arc {a b u T L : ℝ} (ht : 0 < T) (hl : 0 < L)
    (ha : |a| ≤ b/T) (hu : |u| ≤ T/L) :
    |a*u| ≤ b/L := by
  rw [abs_mul]
  apply le_trans (mul_le_mul ha hu (abs_nonneg _) ((abs_nonneg _).trans ha))
  exact le_of_eq (by field_simp)

end B33
#print axioms B33.gm_energy
#print axioms B33.gm_variation
#print axioms B33.gm_ratio
#print axioms B33.gm_correction
#print axioms B33.gm_positive
#print axioms B33.gm_residue
#print axioms B33.gm_remainder
#print axioms B33.gm_arc
