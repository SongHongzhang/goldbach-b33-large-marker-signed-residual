import Mathlib

namespace B33

theorem sc_gap (a b u h j : ℤ) (hu : 0 < u) (hh : 0 < h) (hj : 0 < j)
    (hne : a*j ≠ b*h) :
    (1:ℝ) / (u*h*j) ≤ |(a:ℝ)/(u*h)-(b:ℝ)/(u*j)| := by
  have hi : (1:ℤ) ≤ |a*j-b*h| := by
    have hx := abs_pos.mpr (sub_ne_zero.mpr hne)
    omega
  have hr : (1:ℝ) ≤ |(a:ℝ)*j-b*h| := by exact_mod_cast hi
  have eq : (a:ℝ)/(u*h)-(b:ℝ)/(u*j)=((a:ℝ)*j-b*h)/(u*h*j) := by
    field_simp
  rw [eq, abs_div, abs_of_pos (show 0 < (u:ℝ)*h*j by positivity)]
  exact div_le_div_of_nonneg_right hr (by positivity)

theorem sc_mesh : (85.0001:ℚ)+2*17 < 120 ∧
    (85.0001:ℚ)+17 < 175.93 ∧ (176:ℚ)+0.02-74.6997-84.9999 < 17 := by
  norm_num

theorem sc_scale (r b u v U V p q : ℝ) (hr : 0 < r) (hb : 0 < b)
    (hu : 0 < u) (hv : 0 < v) :
    r*b/(b*U*(r*V))=1/(U*V) ∧
    r*V/(r*v)*p=V/v*p ∧ (b*U/u*q)/b=U/u*q := by
  refine ⟨?_, ?_, ?_⟩
  · by_cases h : U*V = 0
    · rcases mul_eq_zero.mp h with ht|ht <;> simp [ht]
    · have := left_ne_zero_of_mul h
      have := right_ne_zero_of_mul h
      field_simp
  · field_simp
  · field_simp

theorem sc_phase (s t u v x y a b p q k l : ℝ) :
    s*u*x+t*(1+k)*v*y+b*q+(1+l)*a*p =
    s*u*x+t*v*y+b*q+a*p + k*(t*v*y)+l*(a*p) := by ring

theorem sc_flat {ι : Type} (S : Finset ι) (a x : ι → ℂ) (c : ℕ → ℂ)
    (d : ℕ) (h : ∀ j : ℕ, 0 < j → j ≤ d → ∑ i ∈ S, a i * x i ^ j = 0) :
    (∑ i ∈ S, a i * ∑ j ∈ Finset.range (d+1), c j * x i ^ j) =
    c 0 * ∑ i ∈ S, a i := by
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm, Finset.sum_eq_single_of_mem 0 (Finset.mem_range.mpr (by omega))]
  · simp [mul_comm]
  · intro j hj hne
    rw [Finset.mem_range] at hj
    simp_rw [mul_left_comm (a _) (c j)]
    rw [← Finset.mul_sum, h j (by omega) (by omega), mul_zero]

theorem sc_kill (c d s t : ℂ) :
    let F := fun x y : ℂ => c+d+s*x+t*y
    F 1 1-F 1 (-1)-F (-1) 1+F (-1) (-1)=0 := by
  dsimp
  ring

theorem sc_single (t a b c : ℂ) (ht : t ≠ 0) (ha : a=0) (hb : b=0) :
    t^3*(a/t+b/t^2+c/t^3)=c := by
  rw [ha,hb]
  field_simp
  ring

end B33

#print axioms B33.sc_gap
#print axioms B33.sc_mesh
#print axioms B33.sc_scale
#print axioms B33.sc_phase
#print axioms B33.sc_flat
#print axioms B33.sc_kill
#print axioms B33.sc_single
