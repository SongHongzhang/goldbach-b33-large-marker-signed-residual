import Mathlib

namespace B33

open Matrix

theorem vtop_cycle {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (D X : Matrix ι ι ℂ) (V : Matrix ι κ ℂ) (W : Matrix κ ι ℂ) :
    trace (D * X * (V * W) * X * (V * W) * X * (V * W) * X) =
    trace ((W * X * D * X * V) * (W * X * V)^2) := by
  simp only [sq, Matrix.mul_assoc]
  rw [trace_mul_comm (W : Matrix κ ι ℂ)]
  simp only [Matrix.mul_assoc]
  rw [trace_mul_comm X]
  simp only [Matrix.mul_assoc]

theorem vtop_collapse {ι : Type*} (s : Finset ι) (x : ι → ℝ) (t : ℝ)
    (ht : 0 ≤ t) (hx : ∀ i ∈ s, t ≤ x i) :
    t^11 * ∑ i ∈ s, x i ≤ ∑ i ∈ s, (x i)^12 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  rw [show (x i)^12 = (x i)^11 * x i from pow_succ _ _]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht (hx i hi) 11) (ht.trans (hx i hi))

theorem vtop_energy {ι : Type*} (s : Finset ι) (x : ι → ℝ) (K : ℝ)
    (h : ∀ i ∈ s, |x i| ≤ K) :
    |∑ i ∈ s, x i| ≤ (s.card : ℝ)*K := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa using (Finset.sum_le_sum (s := s) h)

theorem vtop_single :
    (6*16.299-85.0001 : ℚ) > 12 ∧
    (3*16.3105+11*1.45-73.9998 : ℚ) < -9 ∧
    (3*16.3105+22*1.45-84.9999 : ℚ) < -4.16 ∧
    (4*16.3105+11*1.45-73.9998-84.9999/2 : ℚ) < -35 := by norm_num

theorem vtop_joint :
    (3*16.3105+22*1.58-84.9999-2*1.45 : ℚ) < -4.20 ∧
    (3.5*16.3105+44*1.58-1.5*84.9999-3*1.45 : ℚ) < -5.2 ∧
    (4*16.3105+66*1.58-2*84.9999-4*1.45 : ℚ) < -6.2 := by norm_num

end B33

#print axioms B33.vtop_cycle
#print axioms B33.vtop_collapse
#print axioms B33.vtop_energy
#print axioms B33.vtop_single
#print axioms B33.vtop_joint
