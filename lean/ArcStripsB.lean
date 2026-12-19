import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem barcstrips_factor (r b a c : ℤ) (h : c*(r+b)=a*r*b) :
    (a*r-c)*(a*b-c)=c^2 := by
  calc
    _ = c^2 + a*(a*r*b-c*(r+b)) := by ring
    _ = _ := by rw [h]; ring

theorem barcstrips_difference (a b c d : ℤ) :
    (a+b)*c*d-(c+d)*a*b = (a*c*d+b*c*d)-(c*a*b+d*a*b) := by ring

theorem barcstrips_band (q j u t : ℝ)
    (hq : 0 < q) (hj : 0 < j) (hu : j ≤ u) (hu' : u < 2*j)
    (ht : q/(16*j) ≤ t) (ht' : t ≤ q/(8*j)) :
    q/16 ≤ u*t ∧ u*t ≤ q/4 := by
  have lo := (div_le_iff₀ (show 0 < 16*j by linarith)).mp ht
  have hi := (le_div_iff₀ (show 0 < 8*j by linarith)).mp ht'
  have ht0 := le_trans (by positivity : 0 ≤ q/(16*j)) ht
  constructor
  · nlinarith [mul_le_mul_of_nonneg_right hu ht0]
  · nlinarith [mul_le_mul_of_nonneg_right hu'.le ht0]

theorem barcstrips_product (x y : ℝ) :
    2*(x*y)^2 ≤ x^4+y^4 := by nlinarith [sq_nonneg (x^2-y^2)]

theorem barcstrips_count (j n a b : ℝ) (hj : 0 < j) :
    (n/j)*(j*a*b)=n*a*b := by field_simp

theorem barcstrips_scale (q h k z : ℝ) (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) :
    (q/(h*k^2))*(k^4/(q*h)*z^2) = (k*z/h)^2 := by field_simp

theorem barcstrips_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := 4*k-x-d
    0 < z₀ → t+(j-2*z₀)/2 < -2*z₀-1.74 ∧
    5.57 < j-2*z₀ ∧ 66.52 < x-2*z₀ ∧ 2*k < x := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.barcstrips_factor
#print axioms B33.barcstrips_difference
#print axioms B33.barcstrips_band
#print axioms B33.barcstrips_product
#print axioms B33.barcstrips_count
#print axioms B33.barcstrips_scale
#print axioms B33.barcstrips_window
