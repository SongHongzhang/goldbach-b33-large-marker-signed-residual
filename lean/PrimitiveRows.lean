import Mathlib

namespace B33

open Finset

theorem primitive_mask {x k p : ℂ} :
    x*k = x*(k+p) - x*p := by ring

theorem primitive_rank {x y p k : ℂ}
    (h : p ≠ 0) (hd : p-1 ≠ 0)
    (hk : x*k = x/p) (hl : y*k = y/p) :
    k-x*y = (1-x)*(1-y)*(k+1/(p*(p-1))) -
      p/(p-1)*(x-1/p)*(y-1/p) := by
  have hxy : x*y*k = x*y/p := by rw [mul_assoc, hl]; ring
  have a : p*x*k = x := by rw [mul_assoc, hk]; field_simp
  have b : p*y*k = y := by rw [mul_assoc, hl]; field_simp
  have c : p*(x*y)*k = x*y := by rw [mul_assoc, hxy]; field_simp
  field_simp
  ring_nf
  linear_combination (norm := ring) (p-1) * a + (p-1) * b - (p-1) * c

theorem primitive_zero {p x : ℂ} (h : p ≠ 0) (hd : p-1 ≠ 0) :
    p*x-1-1/p-1/p^2-1/(p^2*(p-1)) = p*(x-1/(p-1)) := by
  field_simp
  ring

theorem primitive_shift {w d a c r : ℝ} (ha : 0 < a) (hc : 0 < c) :
    (r*d)^3*w/(a*c) = r^3*(w*d^3/(a*c)) := by
  field_simp

theorem primitive_budget {m n q j a c d : ℝ}
    (hm : |m-80| ≤ 0.00001) (hn : |n-32| ≤ 0.00001)
    (hq : |q-85| ≤ 0.00001) (hj : |j-11| ≤ 0.00001)
    (hd : 0.001 ≤ d) (ha : 0 ≤ a) (hc : c ≤ d) :
    (m+n-a)/2-2*d-(q+j-m/2) ≤ -0.0019 ∧
    n-a+(q+j-d)/4-2*d-(q+j-m/2) ≤ -0.0019 ∧
    c/2-4*d ≤ -3.5*d := by
  simp only [abs_le] at *
  refine ⟨?_,?_,?_⟩ <;> linarith

#print axioms primitive_mask
#print axioms primitive_rank
#print axioms primitive_zero
#print axioms primitive_shift
#print axioms primitive_budget
end B33
