import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem browdeg_endpoints (a b : ℝ) : 2*a*b ≤ a^2+b^2 := by
  nlinarith [sq_nonneg (a-b)]

theorem browdeg_weight (p t : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    (p*t)^2 ≤ p*t^2 := by
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_right (by nlinarith : p^2 ≤ p) (sq_nonneg _)

theorem browdeg_cost (d h k l q : ℝ) (hh : h ≠ 0) (hl : l ≠ 0) (hk : k ≠ 0) :
    d * (h*k^2) * q / (h^2*l*k^2) = d/h * q/l := by
  field_simp

theorem browdeg_range (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let w := x/2-d/4-k
    2*p+28.35-d+2*w-l < -0.114 ∧ p-k < -12.98 ∧
    p+d-x < -6.98 ∧ p-d < -18 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.browdeg_endpoints
#print axioms B33.browdeg_weight
#print axioms B33.browdeg_cost
#print axioms B33.browdeg_range
