import Mathlib
namespace B33
open Finset

theorem gap_cube_left {q v j c : ℤ} (h : q-v = j*c) :
    q ∣ j^3*c^3+v^3 := by
  rw [← mul_pow, ← h]
  use q^2-3*q*v+3*v^2
  ring

theorem gap_cube_right {q v j c : ℤ} (h : q-v = j*c) :
    v ∣ j^3*c^3-q^3 := by
  rw [← mul_pow, ← h]
  use -(3*q^2-3*q*v+v^2)
  ring

theorem gap_scale {K : Type*} [Field K] {j d t c b : K}
    (hj : j ≠ 0) (hd : d ≠ 0) (ht : t ≠ 0)
    (h : j*c = t) : (b*c^3/d)/t^2 = b*t/(j^3*d) := by
  field_simp
  rw [← h]
  ring

theorem gap_sparse {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (∑ i ∈ s, a i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, a i^2 := by
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
    sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a

theorem gap_height {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    j+t-q < 38.001 ∧ 2*j+t-2*q < -35.99 ∧
    t-q-2*j-5.2 < -0.199 ∧ t-q-2*j-5.1 < -0.099 ∧
    t-q-2*j-5.2+0.01 < -0.189 ∧
    3*q+j-2*t > 41.99 ∧ 2*q-t+0.01 < 58.011 ∧ q-j-5.2 > 68.79 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms gap_cube_left
#print axioms gap_cube_right
#print axioms gap_scale
#print axioms gap_sparse
#print axioms gap_height
end B33
