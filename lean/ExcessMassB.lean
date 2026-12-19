import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bexcess_split {A : Type} [Ring A] (u v m n a b : A) :
    u*m*v*n - (u-a)*m*(v-b)*n =
    a*m*v*n + u*m*b*n - a*m*b*n := by
  simp only [sub_mul, mul_sub]
  abel

theorem bexcess_scale (r k d : ℝ) (hk : k ≠ 0) (hr : r ≠ 0) :
    (r*d/k)^2/r = r*d^2/k^2 := by field_simp

theorem bexcess_pair (a b c t : ℝ) (h : |a| ≤ t) (j : |b| ≤ t)
    (g : |c| ≤ t) : |a+b-c| ≤ 3*t := by
  linarith [abs_sub (a+b) c, abs_add_le a b]

theorem bexcess_range (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let r := 2*l+g
    let w := x/2-d/4-k
    let t := (x-d)/2-k
    p+12.7-k < -0.28 ∧
    p+12.7-k+w+r+t/2 < -0.049 ∧
    p+2*12.7+r-2*k < -5.59 ∧
    p+12.95-k < -0.039 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bexcess_split
#print axioms B33.bexcess_scale
#print axioms B33.bexcess_pair
#print axioms B33.bexcess_range
