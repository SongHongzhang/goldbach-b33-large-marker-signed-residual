import Mathlib
namespace B33
open Finset
open scoped ComplexConjugate

theorem twist_center {ι : Type*} [Fintype ι] (π : Equiv.Perm ι) (G H : ι → ℂ)
    (a : ℂ) :
    (∑ i, G i * conj (H (π i))) - a * conj (∑ i, H i) =
    ∑ i, (G i-a) * conj (H (π i)) := by
  simp_rw [sub_mul]
  rw [sum_sub_distrib, ← mul_sum, ← map_sum, Equiv.sum_comp π H]

theorem twist_norm {ι : Type*} [Fintype ι] (π : Equiv.Perm ι) (G H : ι → ℂ) :
    ‖∑ i, G i * conj (H (π i))‖ ^ 2 ≤
      (∑ i, ‖G i‖^2) * ∑ i, ‖H i‖^2 := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2).trans
  simp only [norm_mul, RCLike.norm_conj]
  have h := sum_mul_sq_le_sq_mul_sq (univ : Finset ι)
    (fun i => ‖G i‖) (fun i => ‖H (π i)‖)
  simpa only [Equiv.sum_comp π (fun i => ‖H i‖^2)] using h

theorem twist_degree {m M p v y z t : ℝ} (hM : 0 < M) (hm : M ≤ m)
    (hy : M ≤ y) (hz : z ≤ 16*M)
    (hp : p*m+y=t) (hv : v*m+z=t) : p-v ≤ 15 := by
  by_contra! h
  nlinarith [mul_pos (sub_pos.mpr h) (hM.trans_le hm)]

theorem twist_divisor {p m y k q d : ℕ} (h : p*m+y=k*q)
    (hm : d ∣ m) (hy : d ∣ y) (hc : d.Coprime q) : d ∣ k := by
  apply hc.dvd_of_dvd_mul_right
  rw [← h]
  exact dvd_add (dvd_mul_of_dvd_right hm p) hy

theorem twist_budget {m q n : ℝ} (hm : |m-80| ≤ 0.0002)
    (hq : |q-85| ≤ 0.0001) (hn : |n-32| ≤ 0.0001) :
    12*13.7 < 2*q ∧ q-12*13.7+11*6.5 < -7.89 ∧
    q/2-m+q-12*13.7+11*10.1+0.001 < -5.79 ∧
    q-m-10.1+0.001 < -5.098 ∧ q-m+0.001 < 5.002 ∧
    (-5.098+5.002)/2 < (-0.047 : ℝ) ∧
    8.699 < 13.7+m-q ∧ 13.7+m-q < 8.701 ∧
    13.6+n+13.7 < q ∧ q-m-13.7+0.001+8.6 < -0.098 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith
#print axioms twist_center
#print axioms twist_norm
#print axioms twist_degree
#print axioms twist_divisor
#print axioms twist_budget
end B33
