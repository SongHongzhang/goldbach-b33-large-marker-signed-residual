import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bratiomel_cancel (a b d : ℝ) : (a+d)-(b+d)=a-b := by ring

theorem bratiomel_weight (v t : ℝ) (hv : 0 ≤ v) (ht : t ≤ 1/2) :
    v ≤ 2*((1-t)*v) := by nlinarith

theorem bratiomel_bad (n m d r : ℝ) (hm : 0 < m)
    (h : n ≤ m*d^2) (hx : r*m ≤ 4*n) : r ≤ 4*d^2 := by
  apply le_of_mul_le_mul_right _ hm
  linarith

theorem bratiomel_mult (b r s k d : ℝ) (hk : 0 ≤ k) (hd : 0 ≤ d)
    (hr : 0 ≤ r) (hs : s ≤ k^2) (hu : b^2 ≤ r*s) (hw : r ≤ 4*d^2) :
    b ≤ 2*d*k := by
  have h := mul_le_mul_of_nonneg_left hs hr
  have g := mul_le_mul_of_nonneg_right hw (sq_nonneg k)
  have j : 0 ≤ 2*d*k := by exact mul_nonneg (by linarith) hk
  nlinarith

theorem bratiomel_scale (q h k : ℝ) (hh : h ≠ 0) (hk : k ≠ 0) :
    q^2*k^5/(h*k^2)/(k^2)^5=q^2/(h*k^7) := by
  field_simp

theorem bratiomel_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p-l-k/2+(2*x-d-2*k)/10 < -0.08 := by
  linarith

end B33

#print axioms B33.bratiomel_cancel
#print axioms B33.bratiomel_weight
#print axioms B33.bratiomel_bad
#print axioms B33.bratiomel_mult
#print axioms B33.bratiomel_scale
#print axioms B33.bratiomel_window
