import Mathlib

namespace B33
open Finset
open scoped ComplexConjugate

theorem sv_triangle (m : ℕ) (N h : ℝ) :
    2 * (∑ j ∈ range m, (N - (j+1 : ℝ)*h)) =
      2*m*N - m*(m+1 : ℝ)*h := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

theorem sv_density (m : ℕ) (N h : ℝ) (hl : m*h ≤ N) (hu : N ≤ (m+1 : ℝ)*h) :
    0 ≤ N^2 - 2*h*(∑ j ∈ range m, (N-(j+1 : ℝ)*h)) ∧
      N^2 - 2*h*(∑ j ∈ range m, (N-(j+1 : ℝ)*h)) ≤ N*h := by
  rw [mul_comm 2 h, mul_assoc, sv_triangle]
  constructor
  · have hp : 0 ≤ (m:ℝ)*h^2 := by positivity
    nlinarith [sq_nonneg (N-m*h)]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hu)]

theorem sv_center {ι : Type*} (s : Finset ι) (z : ι → ℂ) (a : ℂ)
    (ha : ∑ i ∈ s, z i = s.card * a) :
    ∑ i ∈ s, ‖z i - a‖^2 = ∑ i ∈ s, ‖z i‖^2 - s.card * ‖a‖^2 := by
  have h (x : ℂ) : ‖x-a‖^2 = ‖x‖^2 - 2 * (x * conj a).re + ‖a‖^2 := by
    simp [Complex.sq_norm, Complex.normSq_apply]
    ring
  simp_rw [h]
  rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, ← Complex.re_sum, ← sum_mul, ha]
  simp [Complex.sq_norm, Complex.normSq_apply]
  ring

theorem sv_pair {ι : Type*} (s : Finset ι) (z : ι → ℂ) :
    (‖∑ i ∈ s, z i‖^2 : ℂ) = ∑ i ∈ s, ∑ j ∈ s, z i * conj (z j) := by
  rw [← Complex.ofReal_pow, Complex.sq_norm, ← Complex.mul_conj]
  simp only [map_sum, sum_mul, mul_sum]
  rw [sum_comm]

theorem sv_inner {u s j : ℝ}
    (h : (0.1381 < s ∧ s < 0.14805 ∧ 0.05255 ≤ j ∧ j ≤ 1/16 ∧ u = s+j) ∨
      (0.2006 < s ∧ s < 0.21055 ∧ u = s)) :
    0.19065 < u ∧ u < 0.21055 := by
  rcases h with ⟨_,_,_,_,_⟩|⟨_,_,_⟩ <;> constructor <;> linarith

theorem sv_spectrum {a y u : ℝ} (ha : a ≤ 0.573975)
    (hy : y ≤ 0.573975) (hl : 0.19065 ≤ u) (hu : u ≤ 0.21055) :
    a+y-1-u ≤ -0.0427 ∧ 2*(a+y-1)-y ≤ -0.278075 ∧
    (max a y+y)/2+u-0.8203125 ≤ -0.0357875 := by
  rw [max_def]
  split <;> refine ⟨?_,?_,?_⟩
  all_goals linarith

theorem sv_scale (M N : ℝ) (hm : M ≠ 0) (hn : N ≠ 0) (r t : ℝ) :
    M/N*(N*r+N^2/M*t) = M*r + N*t := by
  field_simp

end B33

#print axioms B33.sv_triangle
#print axioms B33.sv_density
#print axioms B33.sv_center
#print axioms B33.sv_pair
#print axioms B33.sv_inner
#print axioms B33.sv_spectrum
#print axioms B33.sv_scale
