import Mathlib

namespace B33

theorem bslotmix_step {ι : Type} [Fintype ι] [DecidableEq ι]
    (w : ι → ℝ) (s : Finset ι) (hs : s.Nonempty) (h : ∀ i, 0 ≤ w i) :
    ∃ i ∈ s, (s.card:ℝ)*w i ≤ ∑ j, w j := by
  obtain ⟨i,hi,hle⟩ := Finset.exists_min_image s w hs
  refine ⟨i,hi,?_⟩
  calc
    _ = ∑ _j ∈ s, w i := by simp
    _ ≤ ∑ j ∈ s, w j := Finset.sum_le_sum (fun j hj => hle j hj)
    _ ≤ ∑ j, w j := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ s)
        (fun j _ _ => h j)

theorem bslotmix_inc (a b c d : ℝ) (hb : 0 < b)
    (hc : b ≤ 2*c) (hd : c*d ≤ a) (he : 0 ≤ d) :
    a+d ≤ (1+2/b)*a := by
  field_simp
  nlinarith

theorem bslotmix_double (k : ℕ) :
    (2:ℝ)^(k+1) - 2^k = 2^k := by rw [pow_succ]; ring

theorem bslotmix_sep (m n : ℤ) (x a b : ℝ)
    (ha : |x-a| < 1/20) (hb : |x-b| < 1/20)
    (h : |a-m| < 2/5) (g : |b-n| < 2/5) : m=n := by
  rw [abs_lt] at *
  have h₁ : (m:ℝ) < n+1 := by linarith
  have h₂ : (n:ℝ) < m+1 := by linarith
  norm_cast at h₁ h₂
  omega

theorem bslotmix_pow (M P : ℝ) (k : ℕ) (h : 0 ≤ M) (hp : 0 ≤ P) :
    (1+M)^k*P ≤ Real.exp (k*M)*P := by
  apply mul_le_mul_of_nonneg_right _ hp
  rw [Real.exp_nat_mul]
  exact pow_le_pow_left₀ (by linarith) (by linarith [Real.add_one_le_exp M]) k

end B33

#print axioms B33.bslotmix_step
#print axioms B33.bslotmix_inc
#print axioms B33.bslotmix_double
#print axioms B33.bslotmix_sep
#print axioms B33.bslotmix_pow
