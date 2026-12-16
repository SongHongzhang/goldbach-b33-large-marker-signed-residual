import Mathlib

namespace B33
open Finset

theorem ko_product (a b p : ℤ) :
    (1+p*a)*(1+p*b) = 1+p*(a+b+p*a*b) := by ring

theorem ko_log {R : Type*} [CommRing R] (a b p : R) (hp : p^2 = 0) :
    let f := fun x : R => 2*x - p*x^2
    f (a+b+p*a*b) = f a + f b := by
  dsimp
  linear_combination (-2*a*b*(a+b)-p*a^2*b^2)*hp

theorem ko_inverse {R : Type*} [CommRing R] (p x : R) (hp : p^2 = 0) :
    let y := x + p*x^2
    y - p*y^2 = x := by
  dsimp
  linear_combination (-2*x^3-p*x^4)*hp

theorem ko_offsets {R : Type*} [CommRing R] (a u p s : R) (h : p = s*u) :
    a*p = s*(a*u) := by rw [h]; ring

theorem ko_overlap (j x h : ℝ) (hj : 0 < j) (hx : j ≤ x)
    (hh : 0 ≤ h) :
    h * (1+x^2/j^2+x/j) ≤ 3*h*x^2/j^2 := by
  have h1 : j*x ≤ x^2 := by nlinarith
  have h2 : j^2 ≤ x^2 := by nlinarith
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left h1 hh, mul_le_mul_of_nonneg_left h2 hh]

theorem ko_cost {q j t w z : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    let p := w+j+2*q-t+z
    let x := q-p
    x > j+4.98 ∧ x < 2*j-0.79 ∧
      6.8+z ≥ 1.6 ∧ z+(6.8+z)+2*x-4*j < -5.19 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms ko_product
#print axioms ko_log
#print axioms ko_inverse
#print axioms ko_offsets
#print axioms ko_overlap
#print axioms ko_cost
end B33
