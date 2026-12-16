import Mathlib

namespace B33
open Finset

theorem ps_groups {ι : Type*} (I : Finset ι) (c : ι → ℂ) :
    ‖∑ i ∈ I, c i‖^2 ≤ I.card * ∑ i ∈ I, ‖c i‖^2 := by
  have h := norm_sum_le I c
  have hs := sum_mul_sq_le_sq_mul_sq I (fun _ => (1:ℝ)) (fun i => ‖c i‖)
  exact (pow_le_pow_left₀ (norm_nonneg _) h 2).trans (by simpa using hs)

theorem ps_power {ι : Type*} (I : Finset ι) (w b : ι → ℝ)
    (hw : ∀ i ∈ I, 0 ≤ w i) (hs : ∑ i ∈ I, w i ≤ 1)
    :
    (∑ i ∈ I, w i * b i)^2 ≤ ∑ i ∈ I, w i * (b i)^2 := by
  let m := ∑ i ∈ I, w i * b i
  have h := sum_nonneg (s := I) (f := fun i => w i * (b i - m)^2)
    fun i hi => mul_nonneg (hw i hi) (sq_nonneg _)
  simp_rw [show ∀ i, w i*(b i-m)^2 = w i*b i^2 - (w i*b i)*(2*m)+w i*m^2
    from fun i => by ring] at h
  rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul] at h
  change 0 ≤ _ - m*(2*m) + _*m^2 at h
  change m^2 ≤ _
  nlinarith [mul_le_mul_of_nonneg_right hs (sq_nonneg m)]

theorem ps_cancel {R B : ℝ} {s : ℕ} (h : 0 < R)
    (hm : R^(2*s) ≤ B*R^s) : R^s ≤ B := by
  apply le_of_mul_le_mul_right _ (pow_pos h s)
  rw [two_mul, pow_add] at hm
  exact hm

theorem ps_degree (k : ℕ) : (∑ j ∈ range k, j) + k = ∑ j ∈ range (k+1), j := by
  rw [sum_range_succ]

theorem ps_quadratic (a b c u v w : ℤ) :
    (a*u^2+b*u+c)+(a*v^2+b*v+c)+(a*w^2+b*w+c) =
    a*(u^2+v^2+w^2)+b*(u+v+w)+3*c := by ring

theorem ps_budget (r h : ℝ) : 2*((1+h)/2)-r = 1-(r-h) := by ring

theorem ps_examples :
    (1:ℝ)/6 - (1/3-11/36)/3 = 17/108 ∧
    (1:ℝ)/9 - (1/3-11/36)/6 = 23/216 ∧
    (5*(23/64)+2)/12 = (3:ℝ)*(23/64)/4+3/64 := by norm_num

end B33
#print axioms B33.ps_groups
#print axioms B33.ps_power
#print axioms B33.ps_cancel
#print axioms B33.ps_degree
#print axioms B33.ps_quadratic
#print axioms B33.ps_budget
#print axioms B33.ps_examples
