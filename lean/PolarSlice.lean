import Mathlib

namespace B33

theorem ps_polar (a b c d : ℂ) :
    ((a+b+c+d)-(a-b-c+d)-Complex.I*(a+Complex.I*b-Complex.I*c+d)
       +Complex.I*(a-Complex.I*b+Complex.I*c+d))/4=b := by
  linear_combination ((-b+c)/2) * Complex.I_sq

theorem ps_log (x y u v l i j : ℝ) :
    i*(x-l/2)+j*(y-l/2)+(j*(v-y-l/2)+i*(u-x-l/2)) =
    i*(u-l)+j*(v-l) := by ring

theorem ps_scale (Y u v : ℝ) (h : 0 < Y) (hu : 0 < u) (hv : 0 < v) :
    Y^2/(Real.sqrt Y*u*(Real.sqrt Y*v))^2=1/(u*v)^2 := by
  rw [show Real.sqrt Y*u*(Real.sqrt Y*v)=Y*(u*v) by
    calc
      _ = (Real.sqrt Y)^2*(u*v) := by ring
      _ = _ := by rw [Real.sq_sqrt h.le]]
  field_simp

theorem ps_radial (n M h u p : ℝ) (hn : 0 < n) (hm : 0 < M) (hh : 0 < h)
    (hu : 0 < u) (hp : 0 < p) :
    n*u/(M*h*p^2)*(n*p/(M*h*u^2))=n^2/((M*h)^2*(u*p)) ∧
    n*u/(M*h*p^2)/(n*p/(M*h*u^2))=(u/p)^3 := by
  constructor <;> field_simp

theorem ps_weight (Q T P h u p : ℝ) (hq : 0 < Q) (ht : 0 < T) (hp : 0 < P)
    (hu : 0 < u) (hv : 0 < p) :
    (h/(Q^2/T/P))/(u/Q*(p/Q))=P*h*T/(u*p) := by field_simp

theorem ps_cancel (n T Q j w P : ℝ) (ht : 0 < T) (hq : 0 < Q)
    (hj : 0 < j) (hw : 0 < w) (hp : 0 < P) :
    n/((w*j^3*P)*Q*(Q^2/T/P))=n*T/(w*j^3*Q^3) := by field_simp

theorem ps_cost (x R : ℝ) (hx : x > 0) (hr : R > 0) :
    x*(1+1/R+1/R^2)=x+x^2/(x*R)+x^3/(x*R)^2 := by
  field_simp

theorem ps_budget (t q j w : ℚ) (ht : |t-112| ≤ 0.0003) (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hw : 0 ≤ w) (hw' : w ≤ 0.0001) :
    -0.001 ≤ 176+t-w-3*j-3*q ∧ 176+t-w-3*j-3*q ≤ 0.0009 ∧
    0.14+2*(w+3*j+3*q-176-t) < 0.15 := by
  rw [abs_le] at ht hq hj
  constructor
  · linarith
  constructor <;> linarith

#print axioms ps_polar
#print axioms ps_log
#print axioms ps_scale
#print axioms ps_radial
#print axioms ps_weight
#print axioms ps_cancel
#print axioms ps_cost
#print axioms ps_budget
end B33
