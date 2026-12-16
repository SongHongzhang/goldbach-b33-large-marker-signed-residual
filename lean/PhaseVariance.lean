import Mathlib

namespace B33

theorem bpvrz_gradient (x y z : ℚ) (hy : y ≠ 0) (hz : z ≠ 0) :
    (x*z)*(x*y)/(y*z) = x^2 := by field_simp

theorem bpvrz_increment (x y a b : ℚ) :
    (x+a)*(y+b)-x*y = (x+a/2)*b+(y+b/2)*a := by ring

theorem bpvrz_inverse (x y z a b c : ℚ) :
    x*(z*b+y*c)-y*(z*a+x*c)-z*(y*a+x*b) = -2*y*z*a := by ring

theorem bpvrz_volume (p f z : ℚ) (hp : p ≠ 0) (hf : f ≠ 0) (hz : z ≠ 0) :
    (p^2/f^3)*f*(1+(z^3*f^3/p)/f)*(z^3*f^3/p)/z^3 =
      f*(p+z^3*f^2) := by field_simp

theorem bpvrz_range (s z : ℚ) (hz : z ≤ 1.5)
    (ha : 2*s+z ≤ 106.96) :
    2*s+3*z < 112 ∧ s+z/2-53.5 ≤ -0.02 := by
  constructor <;> linarith

theorem bpvrz_end :
    2*(53.3:ℚ)+0.36 = 106.96 ∧ 2*(53:ℚ)+0.96 = 106.96 ∧
    2*(52.73:ℚ)+1.5 = 106.96 := by norm_num

end B33

#print axioms B33.bpvrz_gradient
#print axioms B33.bpvrz_increment
#print axioms B33.bpvrz_inverse
#print axioms B33.bpvrz_volume
#print axioms B33.bpvrz_range
#print axioms B33.bpvrz_end
