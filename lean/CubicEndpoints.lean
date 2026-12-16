import Mathlib

namespace B33

theorem ce_cubic (p u j k : ℤ) (hk : p-u = j*k) :
    p^3-u^3 = j^3*k^3+3*u*p*(p-u) := by
  rw [← mul_pow, ← hk]
  ring

theorem ce_scale {F : Type*} [Field F] (j t m s k a : F)
    (hj : j ≠ 0) (ht : t ≠ 0) (hm : m ≠ 0) (hs : t^2=m*s) :
    -a*j*s*(j*k)^3/(j^2*t)^2 = -a*k^3/m := by
  field_simp
  rw [hs]
  ring

theorem ce_product {R : Type*} [CommRing R] (h u p e x y : R)
    (hz : h^2 = 0) (hu : h*u=h*e) (hp : h*p=h*e) :
    (u+h*x)*(p+h*y) = u*p + h*e*(x+y) := by
  linear_combination x*y*hz + y*hu + x*hp

theorem ce_reciprocal {R : Type*} [CommRing R] (c v z : R)
    (hv : c*v=1) (hz : z^2=0) :
    (c+z)*(v-z*v^2)=1 := by
  linear_combination (1-z*v)*hv - v^2*hz

theorem ce_stationary {R : Type*} [CommRing R] (x v z a : R)
    (hv : x*v=1) :
    x+z+a*(v-z*v^2) = x+a*v + z*v^2*(x^2-a) := by
  linear_combination -z*(x*v+1)*hv

theorem ce_unroll {R : Type*} [CommRing R] (x y : R) (n : ℕ) :
    (∑ i ∈ Finset.range n, x^i) * ((1-x)*y) + x^n*y = y := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, pow_succ]
    linear_combination ih

theorem ce_absorb {x y z : ℝ} (h : x ≤ y+z) (hz : z ≤ x/2) :
    x ≤ 2*y := by linarith

theorem ce_cost {j e : ℝ} (hj : |j-11| ≤ 0.0001) (he : e ≤ -0.009) :
    j/2 + 700*e < -0.79 := by
  rw [abs_le] at hj
  linarith

#print axioms ce_cubic
#print axioms ce_scale
#print axioms ce_product
#print axioms ce_reciprocal
#print axioms ce_stationary
#print axioms ce_unroll
#print axioms ce_absorb
#print axioms ce_cost
end B33
