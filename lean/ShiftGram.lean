import Mathlib

namespace B33

theorem sg_scale (Y D : ℝ) (hY : 0 < Y) (hD : 0 < D) :
    Y^2*D*D/((Y*D)*(Y*D))=1 := by
  field_simp

theorem sg_diagonal (u s : ℝ) (hs : s^2=1) :
    ((u-1)*(1+s^2)-2*s)/4 = (u-1-s)/2 := by
  rw [hs]
  ring

theorem sg_layer (f u : ℝ) (hf : 0 < f) (hu : 0 < u) :
    f/(f^2*u*u)=1/(f*u^2) := by field_simp

theorem sg_row {ι : Type*} (I : Finset ι) (w : ι → ℝ) :
    (∑ i ∈ I, |w i|)^2 ≤ I.card * ∑ i ∈ I, (w i)^2 := by
  simpa [sq_abs] using Finset.sum_mul_sq_le_sq_mul_sq I (fun _ => (1:ℝ)) (fun i => |w i|)

theorem sg_ratio (H M Q L N : ℝ) (hM : 0 < M) (hQ : 0 < Q)
    (hL : 0 < L) (hN : 0 < N) :
    H/(M*Q*L)/(Q/N) = N*H/(M*Q^2*L) := by field_simp

theorem sg_margin :
    (176:ℚ)+10.41+74.0002-74.6997-2*84.9999-27 < -11.28 ∧
    (16.311:ℚ)+10.4-27 < -0.28 ∧
    (176:ℚ)+1.9-2*85.0001 > 7 ∧
    (176:ℚ)+74.0002-74.6997-2*84.9999-0.21 < 5.1 ∧
    (176:ℚ)+74-74.7-170-0.21 = 5.09 := by norm_num

theorem sg_potential :
    2*(10.4:ℚ)-27 = -6.2 ∧ (17:ℚ)-27 < -6.2 := by norm_num

end B33

#print axioms B33.sg_scale
#print axioms B33.sg_diagonal
#print axioms B33.sg_layer
#print axioms B33.sg_row
#print axioms B33.sg_ratio
#print axioms B33.sg_margin
#print axioms B33.sg_potential
