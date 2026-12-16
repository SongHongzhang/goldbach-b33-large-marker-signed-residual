import Mathlib

namespace B33

theorem fb_inverse (x y w : ℝ) :
    (1+y^2)*(x*y-w)=((1+y^2)*x-y*w)*y-w := by ring

theorem fb_p (x y w : ℝ) :
    y*(x*y-w)+x=(1+y^2)*x-y*w := by ring

theorem fb_q (x y w : ℝ) :
    (1+y^2)*(x*w+y)=((1+y^2)*x-y*w)*w + y*(1+y^2+w^2) := by ring

theorem fb_jac (r y q : ℝ) :
    (q/(1+y^2))^2*(1+r^2)*(1+y^2) = q^2*(1+r^2)/(1+y^2) := by
  field_simp

theorem fb_height :
    (176:ℚ)-74.6997+0.01 < 101.32 ∧ (176:ℚ)-74.6997+0.02+85.0001 < 186.33 ∧
    (176:ℚ)-17/2 > 85.0001+80 ∧ (175.93:ℚ) > 85.0001+80 ∧
    (176:ℚ)-74.6997+0.01-80 < 21.4 := by norm_num

theorem fb_decay (m j : ℕ) (hm : m ≤ 2) (hj : m < j) :
    (43:ℤ)*j + 187*((m:ℤ)-j) ≤ -58 := by omega

theorem fb_weil (u p M h : ℝ) (hu : 0 < u) (hp : 0 < p) (hM : 0 < M) (hh : 0 < h) :
    M*h*Real.sqrt (u*p)/((M*h)^2*u*p)=1/(M*h*Real.sqrt (u*p)) := by
  have hs : 0 < Real.sqrt (u*p) := by positivity
  field_simp
  nlinarith [Real.sq_sqrt (show 0 ≤ u*p by positivity)]

end B33

#print axioms B33.fb_inverse
#print axioms B33.fb_p
#print axioms B33.fb_q
#print axioms B33.fb_jac
#print axioms B33.fb_height
#print axioms B33.fb_decay
#print axioms B33.fb_weil
