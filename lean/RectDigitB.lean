import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem brectdigit_weight (q r v : ℝ) (hq : q ≠ 0) (hr : r ≠ 0) :
    (q^2+v)/q * v/(q*r^2) = v/r^2+v^2/(q^2*r^2) := by
  field_simp

theorem brectdigit_cost (x r u j t : ℝ) :
    (2*j-1)*u+t-x+j*r-2*j*(x/2+r-27) =
    (2*j-1)*u+t-(j+1)*x-j*r+54*j := by ring

theorem brectdigit_cut (x r j a t : ℝ) (h : (2*j-1)*a+t ≤ (j+1)*x+j*r-54*j) :
    t-x+j*r-2*j*(x/2+r-27-a) ≤ a := by linarith

theorem brectdigit_residual (x r a b : ℝ)
    (h : a ≤ (r-54-x)/2) (hb : b ≤ x) :
    b+2*a ≤ r-54 := by linarith

theorem brectdigit_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :

    11*23.90+2*x < 7*x+6*27-54*6 ∧
    11*23.90+6*27 < 7*x+6*27-54*6 ∧
    9*25.13+2*x < 6*x+5*(x-d-0.05)-54*5 ∧
    9*25.13+5*(x-d-0.05) < 6*x+5*(x-d-0.05)-54*5 ∧
    27 < x-d-0.05 ∧ x-d-0.05 < x ∧
    x+2*(-56.01) < 27-54 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem brectdigit_second (q k : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) :
    q*(k^2*(q^2*k^2))/(q*k^3)^2 = q/k^2 := by field_simp

theorem brectdigit_band (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :

    x-2*k+10*14.8/11 < 23.90 ∧
    x-2*k+8*16.5/9 < 25.13 ∧ 70.7 < 2*k ∧
    (85:ℝ)-2*40+10*20.78/11 < 23.90 ∧
    (85:ℝ)-2*40+8*22.64/9 < 25.13 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brectdigit_weight
#print axioms B33.brectdigit_cost
#print axioms B33.brectdigit_cut
#print axioms B33.brectdigit_residual
#print axioms B33.brectdigit_window
#print axioms B33.brectdigit_second
#print axioms B33.brectdigit_band
