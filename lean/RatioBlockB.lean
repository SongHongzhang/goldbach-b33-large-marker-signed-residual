import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

namespace B33

theorem bratioblock_edge (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bratioblock_five (t a b v : ℝ) (ht : 0 ≤ t) (hv : 0 ≤ v)
    (ha : 0 ≤ a) (hb : t^5 ≤ b + a*v^2*(t+v)^3)
    (hx : v ≤ t) (hy : 16*a*v^2 ≤ t^2) : t^5 ≤ 2*b := by
  have h := pow_le_pow_left₀ (by linarith : 0 ≤ t+v) (show t+v ≤ 2*t by linarith) 3
  have g := mul_le_mul_of_nonneg_left h (mul_nonneg ha (sq_nonneg v))
  have j := mul_le_mul_of_nonneg_right hy (pow_nonneg ht 3)
  linarith

theorem bratioblock_scale (q h k d : ℝ) (hh : h ≠ 0) (hk : k ≠ 0) :
    (h*k^3+q*h*k+d*h*k^2)/(h*k^4)=1/k+q/k^3+d/k^2 := by
  field_simp

theorem bratioblock_moment (q h k u : ℝ) (hh : h ≠ 0) (hk : k ≠ 0) :
    q*k^7*u/(h*k^2)/(k^2)^5=q*u/(h*k^5) := by
  field_simp

theorem bratioblock_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p-k/2-l < -1.48 ∧ p+x/2-3*k/2-l < -1.48 ∧
    p-l-k+(x-d)/4+30.8/2 < -0.08 ∧
    p-l-k/2+(x-d+4.9)/10 < -0.08 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bratioblock_edge
#print axioms B33.bratioblock_five
#print axioms B33.bratioblock_scale
#print axioms B33.bratioblock_moment
#print axioms B33.bratioblock_window
