import Mathlib

namespace B33

theorem bscp_trace {ι : Type} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i)^4 ≤ (s.card : ℝ)^3 * ∑ i ∈ s, f i ^ 4 := by
  have h (g : ι → ℝ) : (∑ i ∈ s, g i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, g i^2 := by
    simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) g
  have hh := pow_le_pow_left₀ (sq_nonneg _) (h f) 2
  have h2 := mul_le_mul_of_nonneg_left (h (fun i => f i ^ 2)) (sq_nonneg (s.card : ℝ))
  simp only [← pow_mul] at h2
  norm_num at h2
  rw [mul_pow, ← pow_mul] at hh
  convert hh.trans h2 using 1
  ring

theorem bscp_project (u v d j : ℝ) (hu : u^2 ≤ d) (hv : v^2 ≤ j) :
    (u*v)^2 ≤ d*j := by
  rw [mul_pow]
  exact mul_le_mul hu hv (sq_nonneg v) ((sq_nonneg u).trans hu)

theorem bscp_high (s a : ℝ) (h : a ≤ s) (hp : 0 ≤ s) :
    a*s ≤ s^2 := by rw [sq]; exact mul_le_mul_of_nonneg_right h hp

theorem bscp_norm (q j h t : ℝ) (hj : 0 < j) (hq : 0 < q) (hh : h*j=q) :
    q*h^2*t/(q^2*j)^2 = t/(q*j^4) := by
  field_simp
  rw [← hh]
  ring

theorem bscp_margin :
    (2*27.0004 : ℚ) < 84.9999 ∧
    (112.0003-84.9999-3*10.9999 : ℚ)/2 + 3*3.9/4 < -0.074 ∧
    (112.0003-84.9999-3*10.9999+5.9 : ℚ)/2 < -0.049 ∧
    (112.0003-84.9999-2*10.9999 : ℚ)/2 - 2.55 < -0.049 := by norm_num

end B33

#print axioms B33.bscp_trace
#print axioms B33.bscp_project
#print axioms B33.bscp_high
#print axioms B33.bscp_norm
#print axioms B33.bscp_margin
