import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bspecycle_six (a b n t : ℝ)
    (ha : a^6 ≤ n^5*t) (ht : t ≤ b) (hn : 0 ≤ n) :
    a^6 ≤ n^5*b := ha.trans (mul_le_mul_of_nonneg_left ht (pow_nonneg hn _))

theorem bspecycle_repeated (x y c : ℝ) (hc : 0 ≤ c)
    (ht : x^4 ≤ y+c*x^3) (hx : 2*c ≤ x) : x^4 ≤ 2*y := by
  have hp : 0 ≤ x := by linarith
  have h := mul_le_mul_of_nonneg_right hx (pow_nonneg hp 3)
  nlinarith

theorem bspecycle_size (q k : ℝ) :
    (q*k)^4*(q^2*k^4)=q^6*k^8 := by ring

theorem bspecycle_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p+x/4-d/12-5*k/6-l+1/6 < -0.153 := by
  linarith

end B33

#print axioms B33.bspecycle_six
#print axioms B33.bspecycle_repeated
#print axioms B33.bspecycle_size
#print axioms B33.bspecycle_window
