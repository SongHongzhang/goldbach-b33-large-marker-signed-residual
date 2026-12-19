import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bspectail_pair (h l k i w v q r s : ℤ)
    (he : h^2*k-l^2*i=q*r) (hf : h^2*w-l^2*v=q*s) :
    h^2*(k*v-w*i)=q*(r*v-s*i) := by
  rw [show q*(r*v-s*i)=q*r*v-q*s*i by ring, ← he, ← hf]
  ring

theorem bspectail_residual (q h k : ℝ) (hq : q ≠ 0) (hh : h ≠ 0) (hk : k ≠ 0) :
    (q*k^2)*(h*k/q)/(h*k^4)=1/k := by field_simp

theorem bspectail_clip (u r s m : ℝ) (hu : u ≤ r) (hu0 : 0 ≤ u)
    (hr : 0 ≤ r) :
    s*u ≤ r*max (s-m) 0 + m*u := by
  by_cases h : s ≤ m
  · have g := mul_nonneg hr (le_max_right (s-m) 0)
    nlinarith
  · rw [max_eq_left (by linarith : 0 ≤ s-m)]
    nlinarith

theorem bspectail_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p-k/2-l < -1.49 ∧
    p+x/2+1.4-3*k/2-l < -0.09 ∧
    p+x/4+32.3/4-d/2-k/2-l < -0.15 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bspectail_pair
#print axioms B33.bspectail_residual
#print axioms B33.bspectail_clip
#print axioms B33.bspectail_window
