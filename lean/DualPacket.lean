import Mathlib

namespace B33

theorem dp_phase (s x t m u n l : ℂ) :
    (s-1)*n + (1/2-(s-x-t/3))*m + (1-3*(s-x-t/3))*u -
    t*u + (s-x-t/3-1)*l =
    m/2+u-n-l + (m+3*u-l)*x + (m-l)*t/3+s*(n+l-m-3*u) := by ring

theorem dp_mod (M C d e n a : ℕ) (h : M=C*d*e) :
    M*(n*a) = C*d*(n*(e*a)) := by rw [h]; ring

theorem dp_center (q : ℂ) (h : q ≠ 1) (a : ℂ) :
    ((q-1)*a+1)/(q-1) = a+1/(q-1) := by
  have hn := sub_ne_zero.mpr h
  field_simp

theorem dp_weyl (u n x t : ℂ) :
    (u-n)*(x+t/3) + n*(x+t/3)-u*t/3 = u*x := by ring

theorem dp_common (t m k l : ℂ) :
    (m-k)*t/3 - (m-l)*t/3 = (l-k)*t/3 := by ring

end B33

#print axioms B33.dp_phase
#print axioms B33.dp_mod
#print axioms B33.dp_center
#print axioms B33.dp_weyl
#print axioms B33.dp_common
