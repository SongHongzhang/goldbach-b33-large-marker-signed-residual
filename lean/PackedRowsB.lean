import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bpacked_lift (q u z a t r : ℤ)
    (h : a-t*r=q*u*z) : u ∣ a-t*r := by
  rw [h]
  exact ⟨q*z, by ring⟩

theorem bpacked_zero (a b g h k w s : ℤ)
    (z : a*(w-k)-b*g*h*k*w*s=0) : h ∣ a*(w-k) := by
  exact ⟨b*g*k*w*s, by rw [sub_eq_zero.mp z]; ring⟩

theorem bpacked_shift (a j : ℝ) (ha : |a| ≤ 1/2) (hj : 1 ≤ |j|) :
    |j|/2 ≤ |a+j| := by
  have h : |j| ≤ |a+j|+|a| := by simpa using abs_sub (a+j) a
  linarith

theorem bpacked_cubic (w t : ℝ) (hw : 0 ≤ w) (ht : w ≤ t) :
    w^4 ≤ t*w^3 := by
  rw [show w^4=w*w^3 by ring]
  exact mul_le_mul_of_nonneg_right ht (pow_nonneg hw 3)

theorem bpacked_range (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let j := (32.2:ℝ)
    let w := x/2-d/4-k
    p-d < -18 ∧
    p+w+3*(j-k)/4-l < -0.09 ∧
    p+w-l/4+3*(x+j-d-3*k)/8 < -6.15 ∧
    p+w-l/4-3*(d+l)/8 < -9.2 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bpacked_lift
#print axioms B33.bpacked_zero
#print axioms B33.bpacked_shift
#print axioms B33.bpacked_cubic
#print axioms B33.bpacked_range
