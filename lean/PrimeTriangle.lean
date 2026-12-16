import Mathlib

namespace B33
open Finset

theorem triangle_cubic {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (h : ∀ i ∈ s, 0 ≤ f i) (a : ℝ) (ha : 0 ≤ a) :
    3 * a^2 * (∑ i ∈ s, f i) ≤ (∑ i ∈ s, (f i)^3) + 2 * s.card * a^3 := by
  have t : ∀ i ∈ s, 3 * a^2 * f i ≤ (f i)^3 + 2 * a^3 := by
    intro i hi
    nlinarith [mul_nonneg (sq_nonneg (f i - a)) (add_nonneg (h i hi) (show 0 ≤ 2*a by positivity))]
  have e := sum_le_sum t
  rw [← mul_sum, sum_add_distrib, sum_const, nsmul_eq_mul] at e
  convert e using 1
  ring

theorem triangle_trace_term {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (h : ∀ i ∈ s, 0 ≤ f i) {i : ι} (hi : i ∈ s) :
    (f i)^3 ≤ ∑ k ∈ s, (f k)^3 := by
  exact single_le_sum (fun k hk => pow_nonneg (h k hk) 3) hi

theorem triangle_residue (p q r d e f : ℤ) :
    p ∣ (p*e+q*f+r*d) - (r*d+q*f) := by
  use e
  ring

theorem triangle_local {K : Type*} [Field K] (a q r d f : K)
    (hd : d ≠ 0) (hf : f ≠ 0) :
    a*r/f - (-a*q/d) = a*(r*d+q*f)/(d*f) := by
  field_simp
  ring

theorem triangle_ratio {K : Type*} [Field K] {u v a d f z : K}
    (ha : a ≠ 0) (hd : d ≠ 0) (hf : f ≠ 0) :
    (a*u/d = z*(a*v/f)) ↔ u*f = z*(v*d) := by
  field_simp

theorem triangle_height {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    let h := q-j
    let d := 2*q-t
    let l := t-q
    l-h < -46.99 ∧ 3*l-2*h < -66.99 ∧
    4*l-3*h < -113.99 ∧ 2*l-2*h < -93.99 ∧
    h+d-q > 46.99 ∧ d+0.01 < q ∧
    69.8-q+0.03 < -15.16 ∧ 3*(t-q-2*j) < 15.01 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms triangle_cubic
#print axioms triangle_trace_term
#print axioms triangle_residue
#print axioms triangle_local
#print axioms triangle_ratio
#print axioms triangle_height
end B33
