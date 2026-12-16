import Mathlib

namespace B33

theorem frav_product (Q j L X Y : ℝ) (hq : Q ≠ 0) (hj : j ≠ 0)
    (hl : L ≠ 0) (h : X*Y=Q^2/(j*L)) :
    Q/(j*X)*(Q/(j*Y)) = L/j := by
  rw [div_mul_div_comm, mul_mul_mul_comm j X j Y, h]
  field_simp

theorem frav_det (a b c d x : ℝ) (h : a*d-b*c=1) :
    b*(a*x-c)-a*(b*x-d)=1 := by
  linear_combination h

theorem frav_ratio (q j x L : ℝ) (hq : q ≠ 0) (hj : j ≠ 0)
    (hx : x ≠ 0) (hl : L ≠ 0) :
    q/(L*x)/(q/(j*x))=j/L := by field_simp

theorem frav_total (Q j L : ℝ) (hq : Q ≠ 0) (hj : j ≠ 0) (hl : L ≠ 0) :
    L/Q*(L/j)*j^2*(Q^2/(j*L))^2 = Q^3/j := by field_simp

theorem frav_parallel (s t v z a b : ℤ) :
    (a*s+b*t)*z-(a*v+b*z)*t=a*(s*z-v*t) ∧
    (a*s+b*t)*v-(a*v+b*z)*s= -b*(s*z-v*t) := by
  constructor <;> ring

theorem frav_diag (a b s t v z k : ℤ) (h : s-v=b*k) (g : t-z= -a*k) :
    a*s+b*t=a*v+b*z := by linear_combination a*h+b*g

theorem frav_budget :
    (2*85.0001-10.9999-111.9997 : ℚ) < 47.001 ∧
    (11.0001+47.001/2+2.56 : ℚ) < 37.061 ∧
    (84.9999-37.061 : ℚ) > 47.93 ∧
    (5.299 : ℚ) > 5.07 ∧
    (5.07-5.001 : ℚ) > 0.06 := by norm_num

end B33

#print axioms B33.frav_product
#print axioms B33.frav_det
#print axioms B33.frav_ratio
#print axioms B33.frav_total
#print axioms B33.frav_parallel
#print axioms B33.frav_diag
#print axioms B33.frav_budget
