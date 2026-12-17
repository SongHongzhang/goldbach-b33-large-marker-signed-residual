import Mathlib

namespace B33

theorem bctqz_diff {F : Type*} [Field F] (x y u v a b r s t : F)
    (h : a=r*x+s*y+t) (g : b=r*u+s*v+t) :
    r*(x-u)+s*(y-v)=a-b := by linear_combination g-h

theorem bctqz_unique {F : Type*} [Field F] (r s a b : F)
    (h : r*a=b) (g : s*a=b) (ha : a ≠ 0) : r=s :=
  mul_right_cancel₀ ha (h.trans g.symm)

theorem bctqz_collision (x y u v : ℝ) :
    (x*u+y*v)^2 ≤ (x^2+y^2)*(u^2+v^2) := by
  nlinarith [sq_nonneg (x*v-y*u)]

theorem bctqz_middle (x y z : ℝ) (h : x ≤ y+z) (k : z ≤ 2*x/3) : x ≤ 3*y := by
  linarith

theorem bctqz_scale (s : ℝ) (h : 5599/100 ≤ s) (g : s ≤ 56) :
    let k := s-16
    let p := 4*k-85
    (2*k-3*p/2) ≤ -3246/100 ∧ (74-k-p)/2 ≤ -2047/100 ∧ 2*p-74 ≤ 76 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bctqz_diff
#print axioms B33.bctqz_unique
#print axioms B33.bctqz_collision
#print axioms B33.bctqz_middle
#print axioms B33.bctqz_scale
