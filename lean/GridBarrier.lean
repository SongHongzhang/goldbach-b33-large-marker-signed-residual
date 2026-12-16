import Mathlib

namespace B33

theorem gb_cross {R : Type*} [CommRing R] (h u y a b s t : R) :
    (h*y+s*b)*(h*u+t*a)-(h*y+t*b)*(h*u+s*a)
      = (s-t)*h*(u*b-y*a) := by ring

theorem gb_offset {R : Type*} [CommRing R] (h u y a b s : R) :
    u*(h*y+s*b)-y*(h*u+s*a)=s*(u*b-y*a) := by ring

theorem gb_ratio {F : Type*} [Field F] (h u y a b s t : F)
    (hu : u ≠ 0) (hh : h ≠ 0) (hs : h*u+s*a ≠ 0) (ht : h*u+t*a ≠ 0)
    (hd : u*b-y*a ≠ 0) (hst : s-t ≠ 0) :
    (y/u - (h*y+t*b)/(h*u+t*a)) / ((h*y+s*b)/(h*u+s*a)-(h*y+t*b)/(h*u+t*a)) =
      -t*(h*u+s*a)/((s-t)*h*u) := by
  have de : (h*y+s*b)/(h*u+s*a)-(h*y+t*b)/(h*u+t*a) ≠ 0 := by
    rw [sub_ne_zero, Ne, div_eq_div_iff hs ht, ← sub_eq_zero, gb_cross]
    exact mul_ne_zero (mul_ne_zero hst hh) hd
  rw [div_eq_iff de]
  rw [div_sub_div _ _ hu ht, div_sub_div _ _ hs ht]
  rw [div_mul_div_comm, div_eq_div_iff (mul_ne_zero hu ht) (mul_ne_zero (mul_ne_zero (mul_ne_zero hst hh) hu) (mul_ne_zero hs ht))]
  ring

theorem gb_unit {R : Type*} [CommRing R] (c z i r : R)
    (hc : c*i=1) (hz : z*r=1) : (c*z)*(i*r)=1 := by
  rw [show c*z*(i*r)=c*i*(z*r) by ring,hc,hz,mul_one]

theorem gb_sums {a b c d : ℝ} (ha : 0 ≤ a)
    (hc : c ≤ d) : c*a + d*b ≤ d*(a+b) := by nlinarith

theorem gb_budget {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    let v := 3*q-t-3*j
    v-3*j < q ∧ 3*j+2*q-2*v < -16.99 ∧
    5*(175.9+3*j-2*v) < -4*j ∧
    4*j+q-175.9/2 > 41.04 ∧ 4*j+q-175.9/2 > q-7*j-5.05 := by
  simp only [abs_le] at *
  refine ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

#print axioms gb_cross
#print axioms gb_offset
#print axioms gb_ratio
#print axioms gb_unit
#print axioms gb_sums
#print axioms gb_budget
end B33
