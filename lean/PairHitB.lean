import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bpairhit_eq (a b c t k w : ℤ) (hx : a*k=b*c) (hr : k*t=w*c)
    (hk : k ≠ 0) : a*w=b*t := by
  apply mul_right_cancel₀ hk
  calc
    _ = a*k*w := by ring
    _ = b*c*w := by rw [hx]
    _ = b*(w*c) := by ring
    _ = _ := by rw [← hr]; ring

theorem bpairhit_norm (h k q : ℝ) (hh : h ≠ 0) (hk : k ≠ 0) :
    (q^2*k^2)/(k^4*h*k^2) = q^2/(h*k^4) := by field_simp

theorem bpairhit_holder (z t : ℝ) (hz : 0 ≤ z) (ht : 0 ≤ t) :
    4*z*t^3 ≤ z^4+3*t^4 := by
  have h := mul_nonneg (sq_nonneg (z-t))
    (show 0 ≤ z^2+2*z*t+3*t^2 by nlinarith [mul_nonneg hz ht, sq_nonneg z, sq_nonneg t])
  linarith

theorem bpairhit_exp (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let j := (28.5:ℝ)
    let w := x/2-d/4-k
    p+d-x < -6.98 ∧
    p+w+3*(j-k-l)/4 < -0.119 ∧
    p+w+3*(x+j-d-3*k)/8 < -4.79 ∧
    p+w-3*(d+l)/8 < -6.48 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bpairhit_eq
#print axioms B33.bpairhit_norm
#print axioms B33.bpairhit_holder
#print axioms B33.bpairhit_exp
