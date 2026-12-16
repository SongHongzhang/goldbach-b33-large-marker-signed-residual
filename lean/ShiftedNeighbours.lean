import Mathlib

namespace B33
open Finset

theorem sn_compat {g b c A B v : ℤ} (hb : g ∣ b) (hc : g ∣ c)
    (h : b ∣ v-A) (k : c ∣ v-B) : g ∣ A-B := by
  simpa using dvd_sub (dvd_trans hc k) (dvd_trans hb h)

theorem sn_phase {b c Z n t u v x y k l : ℝ} (hb : b ≠ 0) (hc : c ≠ 0)
    (h : n-Z*(t+v) = b*x) (j : n-Z*(u+v) = c*y) :
    (Z*t-n)*k/b-(Z*u-n)*l/c = -v*Z*(k/b-l/c)-x*k+y*l := by
  field_simp
  linear_combination -c*k*h+b*l*j

theorem sn_geometric {z : ℂ} (m : ℕ) :
    (∑ i ∈ range m, z^i) * (z-1) = z^m-1 := geom_sum_mul z m

theorem sn_bound {z : ℂ} (hz : ‖z‖ = 1) (m : ℕ) :
    ‖∑ i ∈ range m, z^i‖ * ‖z-1‖ ≤ 2 := by
  rw [← norm_mul, sn_geometric]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_pow, hz, one_pow, norm_one]
  norm_num

theorem sn_weight {x y : ℝ} : 2*x*y ≤ x^2+y^2 := by nlinarith [sq_nonneg (x-y)]

theorem sn_nonzero {Z n : ℤ} (h : ¬ Z ∣ n) (t v : ℤ) :
    n-Z*(t+v) ≠ 0 := fun e => h ⟨t+v, sub_eq_zero.mp e⟩

theorem sn_restrict {b c d f : ℝ} (hb : b ≠ 0) (hc : c ≠ 0)
    (hd : d ≠ 0) (hf : f ≠ 0) : (d/b)*(f/c)*(1/(d*f)) = 1/(b*c) := by
  field_simp

theorem sn_average {H g d : ℝ} (hd : 0 < d) (hh : d ≤ H) (hg : 1 ≤ g) :
    1+H*g/d ≤ 2*H*g/d := by
  field_simp
  nlinarith

end B33
#print axioms B33.sn_compat
#print axioms B33.sn_phase
#print axioms B33.sn_geometric
#print axioms B33.sn_bound
#print axioms B33.sn_weight
#print axioms B33.sn_nonzero
#print axioms B33.sn_restrict
#print axioms B33.sn_average
