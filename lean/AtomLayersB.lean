import Mathlib

namespace B33

theorem bladz_split {ι : Type} (s : Finset ι) (r c : ι → ℝ) (j : ℝ)
    (h : ∀ i ∈ s, j ≤ r i) (k : ∀ i ∈ s, 0 ≤ c i) :
    j * ∑ i ∈ s, c i ≤ ∑ i ∈ s, r i * c i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (h i hi) (k i hi))

theorem bladz_power (n m M P W L t : ℝ)
    (hn : 0 ≤ n) (hM : 0 < M)
    (ha : n ≤ M) (h : L^2 ≤ n*m*t) (hw : M*t^2 ≤ W+M^3*P^2) :
    L^4 ≤ M*m^2*(W+M^3*P^2) := by
  calc
    L^4 ≤ (n*m*t)^2 := by rw [show L^4 = (L^2)^2 by ring]; gcongr
    _ = n^2 * (m^2*t^2) := by ring
    _ ≤ M^2 * (m^2*t^2) := by gcongr
    _ = M*m^2*(M*t^2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hw (by positivity)

theorem bladz_grid (j n c : ℝ) :
    j^8*(c*n^3)*(c^2*n^2) = (j*n)^2*(c*j^2*n)^3 := by ring

theorem bladz_square (m c j z p : ℝ) :
    (m/p)^2*(j^2*c^2*z/p^2) = z*(c*(m*j)/p^2)^2 := by ring

theorem bladz_budget (s : ℝ) (lo : 5599/100 ≤ s) (hi : s ≤ 56) :
    (4*s-149)/2-22 ≥ 1548/100 ∧
    ((4*s-149)/2-22+(129-2*s)-11/2)*3/4 = 81/4 ∧
    ((4*s-149)/2-22)/2-(11/2)/4 > 6 ∧
    2*s-107 ≤ 5 ∧ 3*(129-2*s) + (4*s-149) + 6 < 170 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bladz_split
#print axioms B33.bladz_power
#print axioms B33.bladz_grid
#print axioms B33.bladz_square
#print axioms B33.bladz_budget
