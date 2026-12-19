import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem browgraph_linear (a b m r s x y j k : ℤ)
    (hp : r*a+s*b=1) (hx : a*x+b=m*j) (hy : a*y+b=m*k) : m ∣ x-y := by
  refine ⟨r*(j-k)+s*(x*k-y*j), ?_⟩
  calc
    x-y = (r*a+s*b)*(x-y) := by rw [hp, one_mul]
    _ = r*((a*x+b)-(a*y+b))+s*(x*(a*y+b)-y*(a*x+b)) := by ring
    _ = _ := by rw [hx, hy]; ring

theorem browgraph_shift (a b q t u d x y : ℤ)
    (he : a-b*x=q*u*t) (hy : x-y=q*u*d) :
    a-b*y=q*u*(t+b*d) := by
  rw [show y=x-q*u*d by linarith, show a=q*u*t+b*x by linarith]
  ring

theorem browgraph_cost (d h l a t : ℝ) (hh : h ≠ 0) (hl : l ≠ 0)
    (ha : a ≠ 0) (hd : d=h/(l*a)) : d*t/(h*l)=t/(l^2*a) := by
  rw [hd]
  field_simp

theorem browgraph_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p+x/2-d/4-k-l-3*7.8/4 < -0.087 ∧
    2*p+(x-d)/2-k-2*l-9.12 < -0.084 ∧ d-l > 39 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.browgraph_linear
#print axioms B33.browgraph_shift
#print axioms B33.browgraph_cost
#print axioms B33.browgraph_window
