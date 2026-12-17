import Mathlib

namespace B33

theorem bsgxt_parts (x y z : ℝ) :
    x*y*z-1=x*y*(z-1)+(x-1)*(y-1)+(x-1)+(y-1) := by ring

theorem bsgxt_tensor (u v x y : ℝ) :
    (u*v)*(x*y)=(u*x)*(v*y) := by ring

theorem bsgxt_outer {I : Type*} [Fintype I] (u v : I → ℝ) :
    ∑ i, ∑ j, (u i*v j)^2 = (∑ i, (u i)^2)*(∑ j, (v j)^2) := by
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  simp only [mul_pow]

theorem bsgxt_line {F : Type*} [Field F] (a b c x y z : F)
    (hb : b ≠ 0) (h : a*x+b*y=c) (k : a*x+b*z=c) :
    y=z := mul_left_cancel₀ hb (add_left_cancel (h.trans k.symm))

theorem bsgxt_absorb (w y d r t e : ℝ) (hd : 0 ≤ d) (hw : 0 ≤ w)
    (h : w ≤ y+e+t) (k : t^2 ≤ d*(w+r^2)) :
    w ≤ 2*y+2*e+d+r^2 := by
  have m : 2*t ≤ d+(w+r^2) := by
    by_contra! f
    have hp : 0 ≤ w+r^2 := by positivity
    nlinarith [sq_nonneg (d-(w+r^2)), mul_pos (by linarith : 0 < 2*t-d-(w+r^2))
      (by linarith : 0 < 2*t+d+(w+r^2))]
  linarith

theorem bsgxt_range (s : ℝ) (hs : 5599/100 ≤ s) :
    let p := 4*s-149
    11+85/2-p ≤ -2146/100 ∧
    (11+85+26/2)/2-p ≤ -2046/100 ∧
    2*(11:ℝ) ≥ 2046/100 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bsgxt_parts
#print axioms B33.bsgxt_tensor
#print axioms B33.bsgxt_outer
#print axioms B33.bsgxt_line
#print axioms B33.bsgxt_absorb
#print axioms B33.bsgxt_range
