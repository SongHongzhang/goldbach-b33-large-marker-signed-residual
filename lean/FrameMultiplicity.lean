import Mathlib

namespace B33

theorem fmlu_basis (a b c d k : ℤ) :
    a*(d+k*c)-(b+k*a)*c = a*d-b*c := by ring

theorem fmlu_coords (a b c d s t k : ℤ) :
    a*(s-k*t)+(b+k*a)*t = a*s+b*t ∧
    c*(s-k*t)+(d+k*c)*t = c*s+d*t := by
  constructor <;> ring

theorem fmlu_move (a b c d k z : ℝ) :
    (b+k*a)*z-(d+k*c) = (b*z-d)+k*(a*z-c) := by ring

theorem fmlu_count (a b k l : ℤ) (ha : a ≠ 0) (h : b+k*a=b+l*a) :
    k=l := by
  exact mul_right_cancel₀ ha (add_left_cancel h)

theorem fmlu_pair (a b s t x y : ℤ) :
    (a*s+b*t)*y-(a*x+b*y)*t = a*(s*y-t*x) ∧
    (a*s+b*t)*x-(a*x+b*y)*s = -b*(s*y-t*x) := by
  constructor <;> ring

theorem fmlu_back (u c a b s t x y m : ℤ) (hm : m ≠ 0)
    (hd : s*y-t*x=m) (ha : u*y-c*t=a*m) (hb : u*x-c*s= -b*m) :
    a*s+b*t=u ∧ a*x+b*y=c := by
  constructor <;> apply mul_right_cancel₀ hm
  · linear_combination u*hd - s*ha+t*hb
  · linear_combination c*hd - x*ha+y*hb

theorem fmlu_length (j X Y : ℝ) (hY : Y ≠ 0) :
    j*Y^2*(X/Y)=j*(X*Y) := by field_simp

theorem fmlu_budget (D r E : ℝ) (hr : r ≠ 0) :
    D*r*E/r = D*E := by field_simp

theorem fmlu_unbalanced : (5.07 : ℚ) < 2*2.56 ∧
    (11-0.0001 : ℚ) - (5.3+0.001) > 5.69 := by norm_num

end B33

#print axioms B33.fmlu_basis
#print axioms B33.fmlu_coords
#print axioms B33.fmlu_move
#print axioms B33.fmlu_count
#print axioms B33.fmlu_pair
#print axioms B33.fmlu_back
#print axioms B33.fmlu_length
#print axioms B33.fmlu_budget
#print axioms B33.fmlu_unbalanced
