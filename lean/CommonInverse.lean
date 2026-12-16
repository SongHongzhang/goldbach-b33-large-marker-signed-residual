import Mathlib

namespace B33

theorem ci_local {R : Type*} [CommRing R] (u p h x : R)
    (hh : u*h=1) (hp : p*x=1) :
    (u*p*h)*x = 1 ∧ (u*p)*(h*x)=1 := by
  constructor
  · rw [show u*p*h*x = (u*h)*(p*x) by ring, hh, hp, one_mul]
  · rw [show u*p*(h*x) = (u*h)*(p*x) by ring, hh, hp, one_mul]

theorem ci_plug {R : Type*} [CommRing R] (u z h x : R)
    (hh : u*h=1) :
    (u+z*h)*h*x = x + z*h^2*x := by
  linear_combination x*hh

theorem ci_row (a j v s d u p b : ℤ) (hp : p-b=j*v*d) :
    j^2*(v*s) ∣ a*j*s*((u^3-p^3)*b - (u^3-b^3)*p) := by
  refine ⟨-a*d*(u^3 + b*p*(p+b)), ?_⟩
  linear_combination -a*j*s*(u^3+b*p*(p+b))*hp

theorem ci_cycle {R : Type*} [CommRing R] (a b c d : R) :
    (a+c)-(a+d)+(b+d)-(b+c) = 0 := by ring

theorem ci_classes {R : Type*} [CommRing R] (u L x y : R) :
    (u+L*x)*(u+L*y) = u^2+L*(u*(x+y)+L*x*y) := by ring

theorem ci_weight {x y j v h : ℝ} (hx : x=h) (hy : y*v=h) :
    j*v*(x*y)=j*h^2 := by rw [hx, ← hy]; ring

theorem ci_budget {q j t w z : ℝ}
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    q-j-(w+2*q-t+z)/2 > 44.98 ∧ (0.01 : ℝ) - 20.4/4 < -5.05 := by
  simp only [abs_le] at *
  constructor
  · linarith
  · norm_num

theorem ci_rectangle (a b c d x y z t : ℂ)
    (ha : a*star a=1) (hb : b*star b=1) (hc : c*star c=1) (hd : d*star d=1) :
    (a*c*x)*star (b*c*y)*(b*d*z)*star (a*d*t) = x*star y*z*star t := by
  simp only [star_mul]
  calc
    _ = (a*star a)*(b*star b)*(c*star c)*(d*star d)*(x*star y*z*star t) := by ring
    _ = _ := by rw [ha,hb,hc,hd]; ring

#print axioms ci_rectangle
#print axioms ci_local
#print axioms ci_plug
#print axioms ci_row
#print axioms ci_cycle
#print axioms ci_classes
#print axioms ci_weight
#print axioms ci_budget
end B33
