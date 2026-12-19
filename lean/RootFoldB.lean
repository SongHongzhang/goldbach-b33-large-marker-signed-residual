import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem brootfold_fibre (a e : ℂ) :
    (1+e)*a^2 = a^2+e*a^2 := by ring

theorem brootfold_split (x y u v : ℂ) (h : u*v = 1) :
    (x*u)*(y*v) = x*y := by
  calc
    _ = (x*y)*(u*v) := by ring
    _ = _ := by rw [h, mul_one]

theorem brootfold_moment (q k n : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) (hn : n ≠ 0) :
    (k^2*q/(q*n*k^3))^4 * n^2*k*(q*k^3) = q/n^2 := by field_simp

theorem brootfold_eight (q k n : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) (hn : n ≠ 0) :
    (k^2*q/(q*n*k^3))^8 * (n*k)^4 * (q*k^4) = q/n^4 := by field_simp

theorem brootfold_window (s x y z a c g d k : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z) :
    3*10.32 < x+2*27-108 ∧
    3*13.15 < x+2*(x-d-0.05)-108 ∧
    7*20.99 < 3*x+4*27-216 ∧
    7*23.42 < 3*x+4*(x-d-0.05)-216 ∧
    k-x-27 < -54 ∧ 4*k < 2*x := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brootfold_fibre
#print axioms B33.brootfold_split
#print axioms B33.brootfold_moment
#print axioms B33.brootfold_eight
#print axioms B33.brootfold_window
