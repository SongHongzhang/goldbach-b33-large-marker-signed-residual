import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bframecut_absorb (z n e : ℝ) (h : z ≤ n+e)
    (hn : 2*n ≤ z) : z ≤ 2*e := by linarith

theorem bframecut_four (u v a r t : ℝ) (hv : 0 ≤ v)
    (h : u*t ≤ a*r*v^3) : u*v*t ≤ a*r*v^4 := by
  calc
    _ = (u*t)*v := by ring
    _ ≤ (a*r*v^3)*v := mul_le_mul_of_nonneg_right h hv
    _ = _ := by ring

theorem bframecut_small (i j p r : ℝ) (h : i-j > -(p/2+0.05))
    (g : i+j > r-(p/2+0.05)) : i > r/2-p/2-0.05 := by linarith

theorem bframecut_large (i j p r t b : ℝ)
    (h : i+j < p/2+0.05+r+t)
    (g : 3*j+i > r-2*b-(p/2+0.05)) :
    i < r+3*t/2+b+p+0.1 := by linarith

theorem bframecut_budget (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let r := 2*l+g
    let t := (x-d)/2-k
    let b := x/2-d/4-k
    r/2-p/2-0.05 > -2.57 ∧
    r+3*t/2+b+p+0.1 < 4.37 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bframecut_absorb
#print axioms B33.bframecut_four
#print axioms B33.bframecut_small
#print axioms B33.bframecut_large
#print axioms B33.bframecut_budget
