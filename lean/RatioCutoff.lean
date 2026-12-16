import Mathlib

namespace B33

theorem rc_line {R : Type*} [CommRing R] {u p v w d t M r b : R}
    (ha : w+v*d=M*r) (hb : p+u*d=M*b) :
    p*(t*v)-u*(t*w)=M*t*(v*b-u*r) := by
  linear_combination v*t*hb - u*t*ha

theorem rc_multiple {M t k c : ℤ} (hm : M ≠ 0)
    (h : M*k=M*t*c) : t ∣ k := by
  rw [mul_assoc] at h
  exact ⟨c,mul_left_cancel₀ hm h⟩

theorem rc_error {R : Type*} [CommRing R] (u p v w a b y z M k : R)
    (h : p*v-u*w=M*k) :
    p*(u*a-y*v)+y*M*k=u*(p*a-y*w) ∧
    u*(p*b-z*w)-z*M*k=p*(u*b-z*v) := by
  constructor
  · linear_combination -y*h
  · linear_combination z*h

theorem rc_unique {F : Type*} [Field F] (x y r a : F) (hr : r ≠ 0)
    (hx : x*r=a) (hy : y*r=a) : x=y :=
  mul_right_cancel₀ hr (hx.trans hy.symm)

theorem rc_points {R : Type*} [CommRing R] (u c y v t : R) :
    u*(t*c)-y*(t*v)=t*(u*c-y*v) := by ring

theorem rc_mass {e t m : ℝ} (ht : t ≠ 0) :
    (e/t)^2*(m*t)*t=m*e^2 := by field_simp

theorem rc_total {n e m q h j y : ℝ} (hm : m ≠ 0) (hq : q ≠ 0)
    (hy : y ≠ 0) (hj : j ≠ 0) :
    (q*h)*n*y*(m*e^2)*(y/j)/(m*q*y)^2=h/m*(n*e^2/(q*j)) := by
  field_simp

theorem rc_budget {q j t w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : 0 ≤ w) (hw' : w ≤ 0.0001) :
    let m := w+3*j+41.7
    let z := 2*q-t-41.7
    let n := 2*q+z+0.01-m-36.4
    let e := 2*q+z+0.01-175.93
    n < q ∧ e < q ∧ n+2*e-q-z < -5.31 ∧
    j-z < -5.29 ∧ 2*q-175.93 < q-j-m-5.05-0.17 := by
  simp only [abs_le] at *
  refine ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

#print axioms rc_line
#print axioms rc_multiple
#print axioms rc_error
#print axioms rc_unique
#print axioms rc_points
#print axioms rc_mass
#print axioms rc_total
#print axioms rc_budget
end B33
