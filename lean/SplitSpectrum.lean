import Mathlib

namespace B33
open Finset

/-- Square the inner Hecke sum, then forget the product on the outer pair. -/
theorem mixed_energy {ι κ γ : Type*} (s : Finset ι) (t : Finset κ) (r : Finset γ)
    (x : ι → γ → ℝ) (y : κ → γ → ℝ) :
    (∑ i ∈ s, ∑ j ∈ t, (∑ g ∈ r, x i g * y j g)^2) ≤
    (∑ i ∈ s, ∑ g ∈ r, (x i g)^2) * (∑ j ∈ t, ∑ g ∈ r, (y j g)^2) := by
  rw [sum_mul]
  refine sum_le_sum fun i _ => ?_
  rw [mul_sum]
  exact sum_le_sum fun j _ => sum_mul_sq_le_sq_mul_sq r (x i) (y j)

theorem mixed_fiber {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^2 ≤ (s.card:ℝ) * ∑ i ∈ s, (x i)^2 := by
  simpa using sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) x

theorem split_indices (d e' b g u v e₀ a : ℕ) :
    d * b * g^2 * (e'*(u*v)) = (d*g*u)*(e'*b*g*v) ∧
    (e₀*e')*(b*a) = e'*b*(e₀*a) := by
  constructor <;> ring

/-- The moment estimates can use two distinct dilations of the same newform. -/
theorem split_moments {ι : Type*} (s : Finset ι) (x y : ι → ℝ)
    {e U V : ℝ} (hu : 0 ≤ U)
    (hx : (∑ i ∈ s, (x i)^2) ≤ e*U) (hy : e*(∑ i ∈ s, (y i)^2) ≤ V) :
    (∑ i ∈ s, x i*y i)^2 ≤ U*V := by
  apply (sum_mul_sq_le_sq_mul_sq s x y).trans
  calc
    _ ≤ (e*U)*(∑ i ∈ s, (y i)^2) := mul_le_mul_of_nonneg_right hx (by positivity)
    _ = U*(e*(∑ i ∈ s, (y i)^2)) := by ring
    _ ≤ U*V := mul_le_mul_of_nonneg_left hy hu

theorem mixed_vs_fourth (M N F : ℝ) (h : 0 < F) :
    (1+M*N/F)^2 ≤ (1+M^2/F)*(1+N^2/F) := by
  field_simp
  nlinarith [mul_nonneg h.le (sq_nonneg (M-N))]

end B33

#print axioms B33.mixed_energy
#print axioms B33.mixed_fiber
#print axioms B33.split_indices
#print axioms B33.split_moments
#print axioms B33.mixed_vs_fourth
