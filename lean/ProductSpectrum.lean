import Mathlib

namespace B33

/-- Reinsert the oldform index after the Hecke product. -/
theorem product_index {e e₀ e' d k u v m b t : ℕ}
    (de : e = e₀*e') (dm : m = d*(k*u)) (dt : t = e'*(b*(k*v))) :
    (e*(u*v))*(d*b*k^2) = e₀*m*t := by
  rw [de, dm, dt]
  ring

open Finset in
theorem product_cs {ι : Type*} (s : Finset ι) (x y : ι → ℝ) {D M u : ℝ}
    (hx : ∀ i ∈ s, (x i)^2 ≤ 1)
    (hl : D*(s.card:ℝ) ≤ M/u) (hd : 0 ≤ D) :
    D * (∑ i ∈ s, x i*y i)^2 ≤ (M/u) * ∑ i ∈ s, (y i)^2 := by
  have hx' : ∑ i ∈ s, (x i)^2 ≤ (s.card:ℝ) := by
    simpa using sum_le_sum hx
  refine le_trans (mul_le_mul_of_nonneg_left (sum_mul_sq_le_sq_mul_sq s x y) hd) ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    ((mul_le_mul_of_nonneg_left hx' hd).trans hl) (by positivity)

theorem reciprocal_shape {P W V c z : ℝ} (hp : 0 < P) (hw : 0 < W) (hv : 0 < V)
    (hc : 0 < c) (hz : 0 < z) :
    let H := P*W*V/z
    let F := V^2/c
    let M := P/W
    let N := H*V/c
    M*N*z = P^2*F ∧ M*N/F = P^2/z ∧
      H^2*F*M/P^2 = (H*V)^2/(P*W*c) := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem product_region {a q j w : ℝ} (ha : a ≤ 0.54551) (hq : q ≤ 0.52)
    (hj : j ≤ 1/16) (hw : q/2+j ≤ w) :
    let v := q+j-w
    let t := a+q+j-1
    a+q-0.066 < 1-0.0004 ∧ 1.5*a+0.066+j < 0.95 ∧
    a+q/2+2*j < 0.95 ∧ 2*t-a < -0.25 ∧
    t+v-(w+a)/2 + max 0 (1/4-v) + max 0 (a-1/2) ≤ -0.0004 := by
  dsimp
  simp only [max_add, add_max, max_le_iff]
  repeat' first | apply And.intro | linarith

theorem product_gain {a q : ℝ} (ha : a ≤ 0.5455) (hq : q ≤ 0.52) :
    1.5*a + 1.25*q + 1/32 ≤ 1.5 - 0.0005 ∧
    (1.75 : ℝ)*0.52+1/16-121/128 > 0.027 := by
  constructor <;> linarith

theorem tail_identity (d d₀ j j₀ : ℝ) :
    d*j - (d-d₀)*(j-j₀) = d₀*j+(d-d₀)*j₀ := by ring

end B33

#print axioms B33.product_index
#print axioms B33.product_cs
#print axioms B33.reciprocal_shape
#print axioms B33.product_region
#print axioms B33.product_gain
#print axioms B33.tail_identity
