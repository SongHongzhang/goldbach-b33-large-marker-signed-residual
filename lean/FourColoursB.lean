import Mathlib

namespace B33

theorem bfourcl_split (a b : ℝ) :
    a*b-1=(a-1)+(b-1)+(a-1)*(b-1) := by ring

theorem bfourcl_pair (a b : ℝ) : (a+b)^2 ≤ 2*(a^2+b^2) := by
  nlinarith [sq_nonneg (a-b)]

theorem bfourcl_three (a b c : ℝ) :
    (a+b+c)^2 ≤ 3*(a^2+b^2+c^2) := by
  nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (b-c)]

theorem bfourcl_compare (x a b : ℝ) :
    x^2 ≤ 2*((x+a)*(x+b))+3*(a^2+b^2) := by
  nlinarith [sq_nonneg (x+a+b),sq_nonneg a,sq_nonneg b]

theorem bfourcl_cov (p : ℝ) (hp : p ≠ 0) :
    p*(1/p-1)^2+(1-p)*(-1)^2=1/p-1 := by field_simp; ring

theorem bfourcl_quantile (m y d p : ℝ) (hp : 1/2 ≤ p) (hd : 0 ≤ d)
    (h : p*(m-2*y) ≤ d) :
    m ≤ 2*y+2*d := by
  by_contra! k
  nlinarith [mul_nonneg (by linarith : 0 ≤ p-1/2) (by linarith : 0 ≤ m-2*y)]

end B33

#print axioms B33.bfourcl_split
#print axioms B33.bfourcl_pair
#print axioms B33.bfourcl_three
#print axioms B33.bfourcl_compare
#print axioms B33.bfourcl_cov
#print axioms B33.bfourcl_quantile
