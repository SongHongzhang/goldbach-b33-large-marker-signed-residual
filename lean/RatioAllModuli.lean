import Mathlib

namespace B33

open Finset

theorem ratio_positive {x r e : ℝ} (h : x ≤ r + e) :
    x ≤ max 0 r + e := h.trans (by gcongr; exact le_max_right _ _)

theorem ratio_first_moment {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    {u v : ℝ} (hu : (s.card : ℝ) ≤ u) (hv : ∑ i ∈ s, (a i)^2 ≤ v) :
    (∑ i ∈ s, a i)^2 ≤ u*v := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  simp at h
  exact h.trans (mul_le_mul hu hv (by positivity) ((by positivity : 0 ≤ (s.card : ℝ)).trans hu))

theorem ratio_norm {q j m : ℝ} (hq : 0 < q) (hj : 0 < j) (hm : 0 < m) :
    Real.sqrt m * Real.sqrt ((q*j^2)^2/m) / (q*j)^2 = 1/q := by
  rw [← Real.sqrt_mul hm.le, mul_div_cancel₀ _ hm.ne', Real.sqrt_sq (by positivity)]
  field_simp

theorem ratio_all_moduli {m n q j u : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (hu : u ≤ 8) :
    let b := n+m-3*q/2-2*j-u/2
    let f := q+2*j-u
    b+19*6.95+max (-f) (f-10*(f-m)) ≤ -0.3 ∧
    (u ≤ 0.25 → b+15*9.61+max (-f) (f-8*(f-m)) ≤ -0.2) := by
  simp only [abs_le] at *
  constructor
  · rw [add_max]; apply max_le <;> linarith
  · intro h
    rw [add_max]; apply max_le <;> linarith

#print axioms ratio_positive
#print axioms ratio_first_moment
#print axioms ratio_norm
#print axioms ratio_all_moduli
end B33
