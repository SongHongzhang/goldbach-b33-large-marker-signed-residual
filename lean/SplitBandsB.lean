import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bsplitbands_relation (a b c d r x z t : ℤ) :
    a*x*z-b*r*z-c*r*x+d*r*z-t*r*x*z =
    (a-t*r)*x*z+(d-b)*r*z-c*r*x := by ring

theorem bsplitbands_reverse (c d v w t : ℝ) (hc : c ≠ 0)
    (h : t*(d-v)=c) (k : t*(d-w)=c) : v=w := by
  have ht : t ≠ 0 := by
    intro he
    rw [he,zero_mul] at h
    exact hc h.symm
  linarith [mul_left_cancel₀ ht (h.trans k.symm)]

theorem bsplitbands_heavy (w p r : ℝ) (hp : 0 < p)
    (hr : 0 < r) (h : w*(p/r) ≤ p*r) : w ≤ r^2 := by
  rw [← mul_div_assoc,div_le_iff₀ hr] at h
  apply le_of_mul_le_mul_right _ hp
  linarith

theorem bsplitbands_window (x y t s a c g d k p l r v j : ℝ)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (ht : t ≤ 112.0001)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hd : d=x+2*y-2*a-c-g-s) (hk : k=s+x+y-t)
    (hp : p=2*s-x-8*a-6*c-2*g) (hl : l=y-a-c-g)
    (hr : r=d+k-x) (hv : v=2*l+(x-d)/2-k) (hj : j=(4*k-x-l)/3) :
    2*(3*(p+0.10)-2*k)+0.30 < r/2 ∧
    2*(3*(p+0.10)-2*k)+0.30 < r/2-v/2 ∧
    4*(p+0.10)-x-j+0.30 < r/2 ∧
    4*(p+0.10)-x-j+0.30 < r/2-v/2 := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

theorem bsplitbands_center :
    2*(3*27.1-2*40)=(2.6:ℝ) ∧ (4*27.1-85-64/3:ℝ)<2.6 := by norm_num

end B33

#print axioms B33.bsplitbands_relation
#print axioms B33.bsplitbands_reverse
#print axioms B33.bsplitbands_heavy
#print axioms B33.bsplitbands_window
#print axioms B33.bsplitbands_center
