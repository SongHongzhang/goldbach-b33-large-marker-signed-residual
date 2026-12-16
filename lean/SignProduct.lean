import Mathlib

namespace B33

theorem sp_reflect {R : Type*} [CommRing R] (x y w : R) :
    y*((-x)*y-(-w))+(-x)=-(y*(x*y-w)+x) ∧
    (-x)*(-w)+y=x*w+y ∧
    (-y)*(x*(-y)-(-w))+x=y*(x*y-w)+x ∧
    x*(-w)+(-y)=-(x*w+y) := by
  refine ⟨?_,?_,?_,?_⟩ <;> ring

theorem sp_product (a b c d : ℝ) :
    (Real.cos (a+b)*Real.cos (c+d)-Real.cos (a+b)*Real.cos (c-d)-
      Real.cos (a-b)*Real.cos (c+d)+Real.cos (a-b)*Real.cos (c-d))/4 =
    Real.sin a*Real.sin b*Real.sin c*Real.sin d := by
  rw [Real.cos_add, Real.cos_add, Real.cos_sub, Real.cos_sub]
  ring

theorem sp_linear (x y w d : ℝ) (hd : d^2=1+w^2) :
    ((d*x+w*y)-y*w=d*x) ∧
    (d*x+w*y)*w+y=d*w*x+d^2*y := by
  constructor
  · ring
  · linear_combination -y*hd

theorem sp_quartic (X Y d w : ℝ) (hd : d ≠ 0) :
    (d*X+w*Y)*Y*(X/d)*(w/d*X+Y)=
    w/d*(X^3*Y+X*Y^3)+(1+w^2/d^2)*X^2*Y^2 := by
  field_simp
  ring

theorem sp_even (X Y a b : ℝ) :
    ((a*(X^3*Y+X*Y^3)+b*X^2*Y^2) +
      (a*((-X)^3*Y+(-X)*Y^3)+b*(-X)^2*Y^2))/2=b*X^2*Y^2 := by ring

theorem sp_weight (w : ℝ) :
    1 ≤ 1+w^2/(1+w^2) ∧ 1+w^2/(1+w^2) < 2 := by
  constructor
  · exact le_add_of_nonneg_right (by positivity)
  · field_simp
    linarith

theorem sp_deriv (w d H K : ℝ) (hd : d ≠ 0) :
    d*H + w*(w/d)*H + w*d*(-w/d^2*K) =
    d*H + (w^2/d)*H - (w^2/d)*K := by
  field_simp
  ring

theorem sp_transport (p r dp dr : ℝ) (h : p+r-dr=0) :
    (dp+dr)-(p+r)=dp := by linarith

#print axioms sp_reflect
#print axioms sp_product
#print axioms sp_linear
#print axioms sp_quartic
#print axioms sp_even
#print axioms sp_weight
#print axioms sp_deriv
#print axioms sp_transport
end B33
