import Mathlib

namespace B33

theorem padr_coordinates (a b c d q l k : ℤ) (h : a*d-b*c=1) :
    (q*a+l*c)*(k*d)-(q*b+l*d)*(k*c) = k*q := by
  linear_combination q*k*h

theorem padr_det (a b c d q l x y : ℤ) :
    (q*a+l*c)*y-(q*b+l*d)*x = q*(a*y-b*x)+l*(c*y-d*x) := by ring

theorem padr_primitive (a b c d x y i k : ℤ)
    (h : a*d-b*c=1) (hv : x*i+y*k=1) :
    (a*y-b*x)*(c*i+d*k)-(c*y-d*x)*(a*i+b*k) = 1 := by
  linear_combination (x*i+y*k)*h+hv

theorem padr_forced (A D l q z t i k : ℤ)
    (h : A*i+D*k=1) (hz : t ∣ A*q+D*l) (hd : t ∣ D) (ha : A*q+D*l=z) :
    t ∣ q ∧ t ∣ z := by
  obtain ⟨s,hs⟩ := hz
  obtain ⟨v,hv⟩ := hd
  constructor
  · exact ⟨i*s+v*(k*q-i*l), by linear_combination i*hs+(k*q-i*l)*hv-q*h⟩
  · exact ⟨s,ha.symm.trans hs⟩

theorem padr_column (s t x y a b q l : ℤ) :
    s*(q*b+l*y)-t*(q*a+l*x)=q*(s*b-t*a)+l*(s*y-t*x) := by ring

theorem padr_square (H j N r E : ℝ) (hj : j ≠ 0) :
    j*H^2*(j*N)^2*r^2*E^2/j = (H*j*N*r*E)^2 := by
  field_simp


theorem padr_scales :
    (0.8-(11-0.0001) : ℚ) < -2*5.07 ∧
    (6.1-(11-0.0001)-(5.3-0.001) : ℚ) < -2*5.07 := by norm_num

end B33

#print axioms B33.padr_coordinates
#print axioms B33.padr_det
#print axioms B33.padr_primitive
#print axioms B33.padr_forced
#print axioms B33.padr_column
#print axioms B33.padr_square
#print axioms B33.padr_scales
