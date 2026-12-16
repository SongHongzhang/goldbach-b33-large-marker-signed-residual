import Mathlib

namespace B33

theorem gf_grid (u k y v l c : ℤ) (hv : v=k*u+l) :
    v*y-u*c = l*y-u*(c-k*y) := by rw [hv]; ring

theorem gf_same (u k y c : ℤ) (hu : u ≠ 0)
    (h : (k*u)*y=u*c) : k*y=c := by
  apply mul_left_cancel₀ hu
  linear_combination h

theorem gf_split (x y a b : ℂ) :
    x*y-(x-a)*(y-b) = a*y + x*b - a*b := by ring

theorem gf_cs {ι : Type*} (s : Finset ι) (x y : ι → ℝ) :
    (∑ i ∈ s, x i*y i)^2 ≤ (∑ i ∈ s, x i^2)*(∑ i ∈ s, y i^2) :=
  Finset.sum_mul_sq_le_sq_mul_sq s x y

theorem gf_freq {q j t w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) (hw : |w| ≤ 0.0001) :
    let v := q+(2*q-t)+0.01-3*j
    let m := w+6*j
    v < 110.02 ∧ v-m < 44.03 ∧ v < 2*q ∧ m < q ∧
    v-q < m ∧ j+(v-m)+v-175.8 < -10.75 ∧
    4*j+t-2*q < -13.99 ∧ q-j-m-5.05 > 2.94 := by
  simp only [abs_le] at *
  refine ⟨by linarith,by linarith,by linarith,by linarith,
    by linarith,by linarith,by linarith,by linarith⟩

theorem gf_tail : (0.01 : ℚ) - 10.74/2 < -5.05 ∧
    (175.8:ℚ) < 175.9 ∧ (175.9:ℚ) < 176 ∧
    (44.03:ℚ)+85.0001-175.8 < -46.76 ∧
    (44.03:ℚ)+110.02+11.0001-175.8 < -10.74 := by norm_num

#print axioms gf_grid
#print axioms gf_same
#print axioms gf_split
#print axioms gf_cs
#print axioms gf_freq
#print axioms gf_tail
end B33
