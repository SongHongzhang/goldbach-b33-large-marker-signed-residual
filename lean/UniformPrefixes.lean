import Mathlib

namespace B33
open Finset

theorem up_spacing {x y a b q : ℝ} (hq : 0 < q)
    (hxy : 1/q ≤ |x-y|) (he : |a-b| ≤ 1/(2*q)) :
    1/(2*q) ≤ |(x+a)-(y+b)| := by
  have h := abs_add_le ((x+a)-(y+b)) (-(a-b))
  rw [show x+a-(y+b)+ -(a-b) = x-y by ring, abs_neg] at h
  have ht : 1/q = 2*(1/(2*q)) := by field_simp
  linarith

theorem up_split {u v q : ℝ} (hu : 0 < u) (hv : 0 < v) (hq : 0 < q) :
    u*v*(u+u*v/q+v+q)/(u*v)^2 = 1/v+1/q+1/u+q/(u*v) := by
  field_simp

theorem up_pair {ι : Type*} (I : Finset ι) (a b : ι → ℂ) :
    2 * ∑ i ∈ I, ‖a i‖ * ‖b i‖ ≤
      (∑ i ∈ I, ‖a i‖^2) + ∑ i ∈ I, ‖b i‖^2 := by
  rw [mul_sum, ← sum_add_distrib]
  exact sum_le_sum fun i _ => by nlinarith [sq_nonneg (‖a i‖ - ‖b i‖)]

theorem up_density {x y a b e f r : ℝ} (hr : 0 ≤ r)
    (h : |x-a| ≤ e) (k : |y-b| ≤ f) (h₀ : a = r*b) :
    |x-r*y| ≤ e+r*f := by
  rw [show x-r*y = (x-a) + r*(b-y) by rw [h₀]; ring]
  refine (abs_add_le _ _).trans (add_le_add h ?_)
  rw [abs_mul, abs_of_nonneg hr, abs_sub_comm]
  exact mul_le_mul_of_nonneg_left k hr

theorem up_scale {a d j p : ℝ} (hd : d > j+2*a+6) (hp : p > 2*(d+j+10)) :
    2*a+4-d < -j ∧ d+10-p/2 < -j := by constructor <;> linarith

theorem up_prefix {ι : Type*} (I : Finset ι) (f : ι → ℂ) (a : ι → ℝ)
    (m : ℝ) (h : ∀ i ∈ I, |a i| ≤ m) :
    ‖∑ i ∈ I, (a i : ℂ) * f i‖ ≤ m * ∑ i ∈ I, ‖f i‖ := by
  rw [mul_sum]
  refine (norm_sum_le _ _).trans (sum_le_sum fun i hi => ?_)
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_right (h i hi) (norm_nonneg _)

theorem up_partial {m : ℕ} (f : ℕ → ℂ) :
    ∑ i ∈ range m, ((i : ℂ) * f i) =
      m * (∑ i ∈ range m, f i) - ∑ i ∈ range m, ∑ j ∈ range (i+1), f j := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun i => ∑ j ∈ range (i+1), f j),
      sum_range_succ f, Nat.cast_succ]
    ring

theorem up_derivative {m : ℕ} {x : ℂ} {r : ℝ} (h : ‖x‖ ≤ r)
    (f : ℕ → ℂ) (hf : ∀ i ∈ range m, ‖f i‖ ≤ r) :
    ‖(m : ℂ) * x - ∑ i ∈ range m, f i‖ ≤ 2*m*r := by
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul,Complex.norm_natCast]
  have hl := (norm_sum_le (range m) f).trans (sum_le_sum hf)
  simp only [sum_const, card_range, nsmul_eq_mul] at hl
  linarith [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg m : (0 : ℝ) ≤ m)]

end B33
#print axioms B33.up_spacing
#print axioms B33.up_split
#print axioms B33.up_pair
#print axioms B33.up_density
#print axioms B33.up_scale
#print axioms B33.up_prefix
#print axioms B33.up_partial
#print axioms B33.up_derivative
