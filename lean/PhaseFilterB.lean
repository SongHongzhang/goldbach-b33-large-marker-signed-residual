import Mathlib

namespace B33

theorem bphfilt_cov (q m : ℝ) (h : q-1 ≠ 0) (hm : m ≠ 0) :
    (q/m)^2*(m*(m-1)/(q*(q-1)))-1=-(q/m-1)/(q-1) := by field_simp; ring

theorem bphfilt_var (q m d r : ℝ) (h : q-1 ≠ 0) :
    (q/m-1)*d-(q/m-1)/(q-1)*(r-d)=(q/m-1)*(q*d-r)/(q-1) := by
  field_simp
  ring

theorem bphfilt_compare (x a b u v : ℝ)
    (ha : (x-a)^2 ≤ u) (hb : (x-b)^2 ≤ v) :
    x^2 ≤ 2*a*b+2*(u+v) := by
  nlinarith [sq_nonneg (x-a-b),sq_nonneg (a-b)]

theorem bphfilt_mass (x l e t : ℝ) (ht : 1/2 ≤ t)
    (he : 0 ≤ e) (h : t*x ≤ 2*t*l+2*e) : x ≤ 2*l+4*e := by
  by_contra! hn
  nlinarith [mul_pos (show 0 < t by linarith) (show 0 < x-2*l-4*e by linarith)]

end B33

#print axioms B33.bphfilt_cov
#print axioms B33.bphfilt_var
#print axioms B33.bphfilt_compare
#print axioms B33.bphfilt_mass
