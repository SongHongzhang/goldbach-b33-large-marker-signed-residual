import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bsharedcenter_relation (h l r x z : ℤ) :
    l*z*(x-r)-h*r*(x-z)=l*z*x-l*z*r-h*r*x+h*r*z := by ring

theorem bsharedcenter_split (g b z x r a m j v : ℤ)
    (hv : x-z=g*v) (hj : b*z*(x-r)-a*v=m*j) :
    (g*b*z-a)*(g*b*(x-r)+a)=g^2*b*m*j+g*b*a*r-a^2 := by
  have hx : x=z+g*v := by linarith
  rw [mul_assoc (g^2*b) m j,← hj,hx]
  ring

theorem bsharedcenter_residue (a d g b r q k : ℤ)
    (h : a-g*b*d=q*k) :
    q ∣ (g*b*a*r-a^2)-g^2*b^2*d*(r-d) := by
  refine ⟨k*(g*b*r-a-g*b*d), ?_⟩
  rw [← mul_assoc,← h]
  ring

theorem bsharedcenter_size (P e b : ℝ) (hp : 0 < P)
    (he : 0 < e) (hb : 0 < b) :
    (P*b)^2*(1/b)^2*(1/e)^2*(e/P)^2=1 := by
  field_simp

theorem bsharedcenter_scales :
    (3*40-85-11:ℝ)/2=12 ∧ (12-2*12.9:ℝ)<0 ∧
    (2*(20.1-4)+2*(4+12.9)-2*33:ℝ)=0 := by norm_num

end B33

#print axioms B33.bsharedcenter_relation
#print axioms B33.bsharedcenter_split
#print axioms B33.bsharedcenter_residue
#print axioms B33.bsharedcenter_size
#print axioms B33.bsharedcenter_scales
