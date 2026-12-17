import Mathlib

namespace B33

theorem bjointcolour_shift (x y : ℝ) (r : ℤ) :
    x-y+2*(r:ℝ)*(x-y) = (1+2*(r:ℝ))*x-(1+2*(r:ℝ))*y := by ring

theorem bjointcolour_center {ι : Type} [Fintype ι] [DecidableEq ι]
    (a b : ι) :
    ∑ j : ι, ((if a=j then (Fintype.card ι:ℝ) else 0)-1) *
      ((if b=j then (Fintype.card ι:ℝ) else 0)-1) =
    (Fintype.card ι:ℝ) * ((if a=b then (Fintype.card ι:ℝ) else 0)-1) := by
  simp only [sub_mul, mul_sub, mul_one, one_mul, Finset.sum_sub_distrib]
  simp [ite_mul, mul_ite]

theorem bjointcolour_load (x j d t : ℝ)
    (h : x ≤ 2*d/j+t) (hj : 0 < j) : j*x ≤ 2*d+j*t := by
  have hh := (le_div_iff₀ hj).mp (show x-t ≤ 2*d/j by linarith)
  linarith

theorem bjointcolour_schur (x y : ℝ) : 2*|x*y| ≤ x^2+y^2 := by
  rw [abs_mul]
  nlinarith [sq_nonneg (|x|-|y|), sq_abs x, sq_abs y]

theorem bjointcolour_margin :
    ((26.8:ℝ)-27.09)/2 < -0.1 ∧ (16.5-16.74:ℝ)/2 < -0.1 ∧
    (26.8:ℝ)-27.09 < -0.2 := by norm_num

end B33

#print axioms B33.bjointcolour_shift
#print axioms B33.bjointcolour_center
#print axioms B33.bjointcolour_load
#print axioms B33.bjointcolour_schur
#print axioms B33.bjointcolour_margin
