import Mathlib

namespace B33
open Finset

theorem ls_center {p c : ℝ} (hp : 0 < p) (hc : 0 < c) :
    let u := c / (p+c)
    0 < u ∧ u < 1 ∧ (1-u)*c - u*p = 0 := by
  have h : 0 < p+c := by positivity
  dsimp
  exact ⟨by positivity, (div_lt_one h).mpr (by linarith), by field_simp; ring⟩

theorem ls_sq {p c : ℝ} (h : 0 < p+c) (x : ℝ) :
    c*(1-x)^2+p*x^2 = p*c/(p+c)+(p+c)*(x-c/(p+c))^2 := by
  field_simp
  ring

theorem ls_min {p c : ℝ} (h : 0 < p+c) (x : ℝ) :
    p*c/(p+c) ≤ c*(1-x)^2+p*x^2 ∧
    (p*c/(p+c) = c*(1-x)^2+p*x^2 ↔ x = c/(p+c)) := by
  rw [ls_sq h]
  constructor
  · exact le_add_of_nonneg_right (mul_nonneg h.le (sq_nonneg _))
  · rw [left_eq_add, mul_eq_zero, sq_eq_zero_iff, sub_eq_zero]
    simp [h.ne']

theorem ls_finite {ι : Type*} (s : Finset ι) (a b c p u : ι → ℝ) :
    (∑ i ∈ s, (a i-b i)*c i) -
    (∑ i ∈ s, (a i-b i)*u i*(p i+c i)) +
    (∑ i ∈ s, b i*((1-u i)*c i-u i*p i)) =
    ∑ i ∈ s, a i*((1-u i)*c i-u i*p i) := by
  rw [← sum_sub_distrib, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by ring

theorem ls_lipschitz {x y p q : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hp : 0 < p) (hq : 0 < q) (h : x*p ≤ y*q) :
    y*q/(1+y*q)-x*p/(1+x*p) ≤ y*q-x*p := by
  have a : 0 ≤ x*p := mul_nonneg hx hp.le
  have b : 0 ≤ y*q := mul_nonneg hy hq.le
  have hc : 0 < 1+x*p := by linarith
  have hd : 0 < 1+y*q := by linarith
  have he : 1 ≤ (1+x*p)*(1+y*q) := one_le_mul_of_one_le_of_one_le (by linarith) (by linarith)
  rw [show y*q/(1+y*q)-x*p/(1+x*p) = (y*q-x*p)/((1+x*p)*(1+y*q)) by
    field_simp; ring]
  exact div_le_self (by linarith) he

theorem ls_variance {p c : ℝ} (h : 0 < p+c) :
    p*c/(p+c) ≤ (p+c)/4 := by
  rw [div_le_iff₀ h]
  nlinarith [sq_nonneg (p-c)]

end B33

#print axioms B33.ls_center
#print axioms B33.ls_sq
#print axioms B33.ls_min
#print axioms B33.ls_finite
#print axioms B33.ls_lipschitz
#print axioms B33.ls_variance
