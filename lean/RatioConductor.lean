import Mathlib

namespace B33

open Finset

theorem conductor_crt {G H : Type*} [Fintype G] [Fintype H]
    (e : G → ℂ) (w : H → ℂ) (z : ℂ) :
    (∑ x, ∑ y, z * e x * w y) = z * (∑ x, e x) * ∑ y, w y := by
  simp only [← mul_sum, ← sum_mul]

theorem conductor_split {G H : Type*} (s : Finset G) (u : Finset H)
    (a b : G → ℂ) (c d : H → ℂ) (f : G → H → ℂ)
    (h : ∀ x ∈ s, ∀ y ∈ u, f x y = a x*c y) :
    (∑ x ∈ s, ∑ y ∈ u, b x * d y * f x y) =
     (∑ x ∈ s, b x * a x) * ∑ y ∈ u, d y * c y := by
  rw [sum_mul]
  refine sum_congr rfl fun x hx => ?_
  rw [mul_sum]
  exact sum_congr rfl fun y hy => by rw [h x hx y hy]; ring

theorem conductor_twist {G : Type*} (s : Finset G)
    (a b : G → ℂ) (x z : ℂ)
    (h : ∀ i ∈ s, a i = x*b i) :
    (∑ i ∈ s, z*a i) = z*x*∑ i ∈ s, b i := by
  rw [mul_sum]
  exact sum_congr rfl fun i hi => by rw [h i hi, mul_assoc]

theorem conductor_contact {q x : ℂ} (hd : q-1 ≠ 0) :
    -(q*(x-1/(q-1)))/(q-1) =
    q/(q-1)^2-q*x/(q-1) := by
  field_simp
  ring

theorem conductor_cost {m n q j t : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (ht : t ≤ 10.9) :
    m+t+n+j-(2*q+4*j-m) ≤ -0.08 ∧
    3*j+2*n+q/2-6-(2*q+4*j-m) ≤ -0.48 ∧
    3*j+2*n-q-(2*q+4*j-m) ≤ -121.98 := by
  simp only [abs_le] at *
  refine ⟨?_,?_,?_⟩ <;> linarith

#print axioms conductor_crt
#print axioms conductor_split
#print axioms conductor_twist
#print axioms conductor_contact
#print axioms conductor_cost
end B33
