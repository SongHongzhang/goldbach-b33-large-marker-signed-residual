import Mathlib

namespace B33

open Finset

theorem cd_shift {n m j : ℤ} : (n-j)-(m-j) = n-m := by ring

theorem cd_mass {ι κ : Type*} [DecidableEq κ] (I : Finset ι) (S : Finset κ)
    (D : ι → Finset κ) (c : ι → ℝ) {K : ℝ} (hc : ∀ i ∈ I, 0 ≤ c i)
    (hd : ∀ i ∈ I, ((D i).card : ℝ) ≤ K) :
    ∑ t ∈ S, ∑ i ∈ I, (if t ∈ D i then c i else 0) ≤ K * ∑ i ∈ I, c i := by
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul]
  have hf : S.filter (fun t => t ∈ D i) ⊆ D i :=
    fun t ht => (mem_filter.mp ht).2
  have hb : ((S.filter (fun t => t ∈ D i)).card : ℝ) ≤ (D i).card := by
    exact_mod_cast card_le_card hf
  exact mul_le_mul_of_nonneg_right (hb.trans (hd i hi)) (hc i hi)

theorem cd_level {κ : Type*} (S : Finset κ) (w : κ → ℝ) {a : ℝ}
    (ha : ∀ t ∈ S, a ≤ w t) :
    S.card * a ≤ ∑ t ∈ S, w t := by
  simpa using sum_le_sum ha

theorem cd_energy {κ : Type*} (D : Finset κ) (r : κ → ℝ)
    {A : ℝ} (ha : 0 ≤ A) (hb : A ≤ ∑ t ∈ D, r t) :
    A^2 ≤ D.card * ∑ t ∈ D, (r t)^2 := by
  have h := sum_mul_sq_le_sq_mul_sq D (fun _ => (1:ℝ)) r
  have h1 : A^2 ≤ (∑ t ∈ D, r t)^2 := by gcongr
  exact h1.trans (by simpa using h)

theorem cd_sidon {κ : Type*} [DecidableEq κ] (D : Finset κ) (r : κ → ℝ)
    (zero : κ) {K : ℝ} (h : ∀ t ∈ D, t ≠ zero → r t ≤ K)
    (hz : zero ∈ D) :
    ∑ t ∈ D, r t ≤ r zero + (D.erase zero).card * K := by
  rw [← add_sum_erase D r hz]
  apply add_le_add_right
  have h' := sum_le_sum (s := D.erase zero) (f := r) (g := fun _ => K)
    fun t ht => h t (mem_of_mem_erase ht) (ne_of_mem_erase ht)
  simpa using h'

theorem cd_absorb {a b c : ℝ} (h : a ≤ b+c) (hc : c ≤ a/2) :
    a ≤ 2*b := by linarith

theorem cd_half {x B C : ℝ} (hB : 0 ≤ B) (hC : 0 ≤ C)
    (h : x^2 ≤ B*x+C) : x ≤ B+Real.sqrt C := by
  by_contra! he
  nlinarith [Real.sq_sqrt hC, Real.sqrt_nonneg C, mul_nonneg hB (Real.sqrt_nonneg C)]

theorem cd_numbers :
    (0.0468:ℝ)/2 = 0.0234 ∧ (0.1093:ℝ)/2 = 0.05465 ∧
    (0.02295:ℝ)/2 = 0.011475 ∧ (0.08545:ℝ)/2 = 0.042725 := by norm_num

end B33
#print axioms B33.cd_shift
#print axioms B33.cd_mass
#print axioms B33.cd_level
#print axioms B33.cd_energy
#print axioms B33.cd_sidon
#print axioms B33.cd_absorb
#print axioms B33.cd_half
#print axioms B33.cd_numbers
