import Mathlib

namespace B33

theorem rrw_lift (u L r h b z : ℤ) (hu : u*h=1+L*b) :
    (u+L*r)*(h+L*z)-1 = L*(b+h*r+(u+L*r)*z) := by
  linear_combination hu

theorem rrw_iff (u L r h b z p : ℤ) (hu : u*h=1+L*b) (hl : L ≠ 0) :
    L*(u*p) ∣ (u+L*r)*(h+L*z)-1 ↔ u*p ∣ b+h*r+(u+L*r)*z := by
  rw [rrw_lift u L r h b z hu]
  exact mul_dvd_mul_iff_left hl

theorem rrw_unique {R : Type*} [CommRing R] (x w z t c : R)
    (hx : x*w=1) (hz : c+x*z=0) (ht : c+x*t=0) : z=t := by
  linear_combination w*hz - w*ht - (z-t)*hx

theorem rrw_phase {R : Type*} [CommRing R] (u L r h z Z : R) :
    u+L*r+Z*(h+L*z) = (u+Z*h)+L*(r+Z*z) := by ring

theorem rrw_pair {F : Type*} [Field F] (r s x p q A : F)
    (hr : r ≠ 0) (hs : s ≠ 0) (hx : x ≠ 0) :
    r*x + A*p/(r*x) - (s*x + A*q/(s*x)) =
      (r-s)*x + A*(p/r-q/s)/x := by
  field_simp
  ring

theorem rrw_scale {F : Type*} [Field F] (t x v : F)
    (ht : t ≠ 0) (hx : x ≠ 0) :
    t*x + v/x = t*x + t*v/(t*x) := by field_simp

theorem rrw_average {ι : Type*} (S : Finset ι) (f : ι → ℂ) :
    ‖∑ i ∈ S, f i‖ ^ 2 ≤ (S.card : ℝ) * ∑ i ∈ S, ‖f i‖ ^ 2 := by
  calc
    _ ≤ (∑ i ∈ S, ‖f i‖) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le S f) 2
    _ ≤ _ := by
      simpa using Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1 : ℝ)) (fun i => ‖f i‖)

theorem rrw_exponents {q j : ℝ} (hq : |q-85| ≤ 0.0001) (hj : |j-11| ≤ 0.0001) :
    q-(q-j)-21.4+0.1 < -10.2 ∧ q/2-(q-j) < -31.49 ∧
    (0.01 : ℝ) - 10.2/2 < -5.05 := by
  simp only [abs_le] at *
  refine ⟨by linarith, by linarith, by norm_num⟩

#print axioms rrw_lift
#print axioms rrw_iff
#print axioms rrw_unique
#print axioms rrw_phase
#print axioms rrw_pair
#print axioms rrw_scale
#print axioms rrw_average
#print axioms rrw_exponents
end B33
