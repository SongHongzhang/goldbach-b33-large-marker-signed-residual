import Mathlib

namespace B33

theorem dttw_row (s t x y a b j : ℤ) :
    s*y-t*x = (s-j*a)*(b+y)-(t-j*b)*(a+x)
       - ((s-j*a)*b-(t-j*b)*a) + j*(a*y-b*x) := by ring

theorem dttw_cocycle (s t x y z w j : ℤ) :
    s*y-t*x + ((s+j*x)*w-(t+j*y)*z) -
      (s*(y+w)-t*(x+z)) = j*(x*w-y*z) := by ring

theorem dttw_edge (s t x y i k f : ℤ) :
    (s+i)*y-(t+k)*x - (s*y-t*x) = i*y-k*x ∧
    f*(s*y-t*x)= (f*s)*y-(f*t)*x := by
  constructor <;> ring

theorem dttw_norm (j N g : ℝ) (hj : j ≠ 0) (hn : N ≠ 0) :
    (j*g)*(j*N)/(j*N)^2=g/N := by field_simp

theorem dttw_density (Q H M r j E : ℝ) (hq : Q ≠ 0) (hh : H ≠ 0)
    (hm : M ≠ 0) (hr : r ≠ 0) (hj : j ≠ 0) (he : E ≠ 0) :
    j * (Q*H*M^2*r/j)/(Q*H*M^2*r^2*E^2)=1/(r*E^2) := by
  field_simp

theorem dttw_rows (Q j N : ℝ) (hj : j ≠ 0) (hn : N ≠ 0) :
    (Q^2/(j^2*N))*j^2=Q^2/N := by field_simp

theorem dttw_exponents :
    (2*5.07 : ℚ) > 5.301 ∧
    (11-0.0001-2*5.07 : ℚ) > 0.85 ∧
    (2*2.43+5.299 : ℚ) > 2*5.07 ∧
    (2/3*2 : ℚ) < 2 := by norm_num

end B33

#print axioms B33.dttw_row
#print axioms B33.dttw_cocycle
#print axioms B33.dttw_edge
#print axioms B33.dttw_norm
#print axioms B33.dttw_density
#print axioms B33.dttw_rows
#print axioms B33.dttw_exponents
