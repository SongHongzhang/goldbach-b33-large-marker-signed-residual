import Mathlib

namespace B33

open Finset
open scoped ComplexConjugate

theorem spectrum_ratio {G : Type*} [CommGroup G] [Fintype G] (a b : G → ℂ) :
    (∑ r : G, ∑ x : G, a x * conj (b (r*x))) =
      (∑ x : G, a x) * conj (∑ y : G, b y) := by
  rw [sum_comm, map_sum, sum_mul]
  apply sum_congr rfl
  intro x _
  rw [← mul_sum]
  congr 1
  exact Equiv.sum_comp (Equiv.mulRight x) (fun y => conj (b y))

theorem spectrum_energy {G : Type*} [CommGroup G] [Fintype G] (a b : G → ℂ) :
    (∑ r : G, ∑ x : G, ‖a x * conj (b (r*x))‖^2) =
      (∑ x : G, ‖a x‖^2) * ∑ y : G, ‖b y‖^2 := by
  simp only [norm_mul, RCLike.norm_conj, mul_pow]
  rw [sum_comm, sum_mul]
  apply sum_congr rfl
  intro x _
  rw [← mul_sum]
  congr 1
  exact Equiv.sum_comp (Equiv.mulRight x) (fun y => ‖b y‖^2)

theorem spectrum_weight {ι : Type*} (s : Finset ι) (a w : ι → ℂ) :
    ‖∑ i ∈ s, w i * a i‖^2 ≤
      (∑ i ∈ s, ‖w i‖) * ∑ i ∈ s, ‖w i‖ * ‖a i‖^2 := by
  have h := sum_mul_sq_le_sq_mul_sq s (fun i => Real.sqrt ‖w i‖)
    (fun i => Real.sqrt ‖w i‖ * ‖a i‖)
  simp only [← mul_assoc, ← sq, mul_pow, Real.sq_sqrt (norm_nonneg _)] at h
  apply le_trans _ h
  exact pow_le_pow_left₀ (norm_nonneg _) (by
    simpa only [norm_mul] using norm_sum_le s (fun i => w i * a i)) _

theorem spectrum_cost {q m n l : ℝ} (hq : |q-85| ≤ 0.002)
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hl : |l-22| ≤ 0.13) :
    2*(q+l-m) + 2*n - q-l ≤ 11.15 ∧
    2*(q+l-m) - q-l ≤ -52.85 ∧
    2*(q+l-m)+2*(q-m) ≤ 64.3 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms spectrum_ratio
#print axioms spectrum_energy
#print axioms spectrum_weight
#print axioms spectrum_cost

end B33
