import Mathlib

namespace B33

theorem btofx_filter (z p : ℂ) (hz : z ≠ 0) :
    z*(2+p/z+z*star p)=p+2*z+z^2*star p := by
  field_simp
  ring

theorem btofx_two (z p : ℂ) :
    (p+2*z+z^2*star p)+(p+2*(-z)+(-z)^2*star p)=2*(p+z^2*star p) := by ring

theorem btofx_three (z p w : ℂ) (h : 1+w+w^2=0) :
    let f := fun x : ℂ => p+2*x+x^2*star p
    f z + f (z*w) + f (z*w^2)=3*p := by
  dsimp only
  linear_combination (2*z+z^2*star p*(1-w+w^2))*h

theorem btofx_center (a b c d : ℂ) :
    (a-b-c+d)+(b-d)+(c-d)+d=a := by ring

theorem btofx_square (s a b v e : ℝ)
    (h : s^2 ≤ v+e^2+s*(a+b)+a*b) :
    s^2 ≤ 2*v+2*e^2+4*(a^2+b^2) := by
  nlinarith [sq_nonneg (s-a-b),sq_nonneg (a-b)]

theorem btofx_budget (s : ℝ) (h : 5599/100 ≤ s) (k : s ≤ 56) :
    let p := 4*s-149
    (11+85+26/2)/2-p ≤ -2046/100 ∧
    4*p-2*85-26 ≤ 104 ∧
    (11:ℝ)-85/2 ≤ -2046/100 ∧
    85-p-32 ≤ -2196/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.btofx_filter
#print axioms B33.btofx_two
#print axioms B33.btofx_three
#print axioms B33.btofx_center
#print axioms B33.btofx_square
#print axioms B33.btofx_budget
