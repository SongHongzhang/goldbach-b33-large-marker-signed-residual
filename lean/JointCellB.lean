import Mathlib

namespace B33

theorem brspz_pair (a b x y : ℝ) :
    2*(a*x)*(b*y) ≤ (a*x)^2+(b*y)^2 := by
  nlinarith [sq_nonneg (a*x-b*y)]

theorem brspz_schur {ι : Type} (s : Finset ι) (a x : ι → ℝ)
    (pos : ∀ i ∈ s, 0 ≤ a i) :
    (∑ i ∈ s, a i*x i)^2 ≤ (∑ i ∈ s, a i)*(∑ i ∈ s, a i*(x i)^2) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun i => Real.sqrt (a i))
    (fun i => Real.sqrt (a i)*x i)
  have h1 : ∀ i ∈ s, Real.sqrt (a i) * (Real.sqrt (a i) * x i) = a i * x i := by
    intro i hi
    rw [← mul_assoc, Real.mul_self_sqrt (pos i hi)]
  have h2 : ∀ i ∈ s, (Real.sqrt (a i) * x i)^2 = a i*(x i)^2 := by
    intro i hi
    rw [mul_pow, Real.sq_sqrt (pos i hi)]
  rw [Finset.sum_congr rfl h1, Finset.sum_congr rfl h2,
    Finset.sum_congr rfl (fun i hi => Real.sq_sqrt (pos i hi))] at h
  exact h

theorem brspz_class (n r S : ℝ) (hn : 0 ≤ n) (hr : 0 ≤ r)
    (h : n*r ≤ S) : n^2*(2*r)^2 ≤ 4*S^2 := by
  rw [show n^2*(2*r)^2 = 4*(n*r)^2 by ring]
  gcongr

theorem brspz_scale (n M P S K : ℝ) (hm : M ≠ 0) (hp : P ≠ 0) :
    (n/M)^2*(K*M*S^2)/(M^3*P^2) = K*(n*S/(M^2*P))^2 := by
  field_simp

theorem brspz_caps (s : ℝ) (lo : 5599/100 ≤ s) (hi : s ≤ 56) :
    39 - ((4*s-149)/2+22) ≤ -(2048/100) ∧
    (39-((4*s-149)/2+22))/4 < -(2*s-107) ∧
    39-2*11 = (17:ℝ) := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.brspz_pair
#print axioms B33.brspz_schur
#print axioms B33.brspz_class
#print axioms B33.brspz_scale
#print axioms B33.brspz_caps
