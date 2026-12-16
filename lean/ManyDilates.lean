import Mathlib

namespace B33

open Finset

def mdCost (d x : ℝ) := (x-d)^2*(x+2*d)

theorem md_tangent {d x r : ℝ} (hd : 0 ≤ d) (hx : 0 ≤ x) (hr : 0 ≤ r) :
    3*r^2*x-(3*r^2*d+2*r^3) ≤ mdCost d x := by
  unfold mdCost
  by_cases h : x ≤ d
  · have h₁ : 0 ≤ (x-d)^2*(x+2*d) := by positivity
    nlinarith [mul_nonneg (sq_nonneg r) (sub_nonneg.mpr h), pow_nonneg hr 3]
  · have hp := mul_nonneg (sq_nonneg (x-d-r)) (show 0 ≤ x-d+2*r by linarith)
    linarith [mul_nonneg hd (sq_nonneg (x-d))]

theorem md_trace {ι : Type*} [Fintype ι] (x : ι → ℝ) (d : ℝ)
    (ht : ∑ j, x j = (Fintype.card ι : ℝ)*d) :
    ∑ j, mdCost d (x j) = (∑ j, x j^3) - (Fintype.card ι : ℝ)*d^3 := by
  have f : ∀ a : ℝ, mdCost d a = a^3 - 3*d^2*a + 2*d^3 := fun a => by
    unfold mdCost
    ring
  simp_rw [f]
  rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, ht, sum_const, card_univ, nsmul_eq_mul]
  ring

theorem md_mass {ι : Type*} [Fintype ι] (x s : ι → ℝ) {d r B H : ℝ}
    (hd : 0 ≤ d) (hr : 0 ≤ r) (hx : ∀ j, 0 ≤ x j)
    (hs : ∀ j, 0 ≤ s j) (hb : ∀ j, s j ≤ B)
    (hm : ∑ j, s j ≤ H) (hv : H*(d+r) ≤ ∑ j, s j*x j)
    (ht : ∑ j, x j = (Fintype.card ι : ℝ)*d) :
    H*r^3 ≤ B*((∑ j, x j^3) - (Fintype.card ι : ℝ)*d^3) := by
  rw [← md_trace x d ht, mul_sum]
  calc
    H*r^3 ≤ 3*r^2*(∑ j, s j*x j) - (3*r^2*d+2*r^3)*(∑ j, s j) := by
      linarith [mul_le_mul_of_nonneg_left hv (show 0 ≤ 3*r^2 by positivity),
        mul_le_mul_of_nonneg_left hm (show 0 ≤ 3*r^2*d+2*r^3 by positivity)]
    _ ≤ _ := by
      rw [mul_sum, mul_sum, ← sum_sub_distrib]
      refine sum_le_sum fun j _ => ?_
      have hc : 0 ≤ mdCost d (x j) := by
        unfold mdCost
        have := hx j
        positivity
      linarith [mul_le_mul_of_nonneg_left (md_tangent hd (hx j) hr) (hs j),
        mul_le_mul_of_nonneg_right (hb j) hc]

theorem md_overlap {ι κ : Type*} [Fintype ι] [Fintype κ]
    (w : ι → κ → ℝ) (u : κ → ℝ) (v : ι → ℝ) {B : ℝ}
    (hu : ∀ j, 0 ≤ u j) (hb : ∀ j, ∑ i, w i j ≤ B)
    (hv : ∀ i, v i ≤ ∑ j, w i j*u j) :
    ∑ i, v i ≤ B * ∑ j, u j := by
  calc
    _ ≤ ∑ i, ∑ j, w i j*u j := sum_le_sum fun i _ => hv i
    _ ≤ _ := by
      rw [sum_comm, mul_sum]
      refine sum_le_sum fun j _ => ?_
      rw [← sum_mul]
      exact mul_le_mul_of_nonneg_right (hb j) (hu j)

theorem md_range {x v : ℝ} (hx : x = 7/9 + 1/144) (hv : v = 5/9) :
    2/3 < x ∧ x < 1 ∧ 7/10*x < v ∧ v < 4/5*x := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem md_gap {x v s y : ℝ} (hx : x = 7/9+y) (hv : v = 5/9)
    (hs : s = 2/3) (hy : y = 1/144) :
    max (2+3*s/2) (max (1+s+3*x-2*v)
      (max (1+2*s+3*x/2-v) (9/8+29*s/16+3*x/2-v))) < y+3*(s+2*v-7/9) := by
  simp only [max_lt_iff]
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.md_tangent
#print axioms B33.md_trace
#print axioms B33.md_mass
#print axioms B33.md_overlap
#print axioms B33.md_range
#print axioms B33.md_gap
