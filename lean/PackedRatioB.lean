import Mathlib

namespace B33

theorem bpckz_ratio {F : Type*} [Field F] (k r a b c d : F)
    (hk : k ≠ 0) (h : k*a=r*b) (g : k*c=r*d) : a*d=c*b := by
  apply mul_left_cancel₀ hk
  linear_combination d*h - b*g

theorem bpckz_tail (x y : ℝ) (h : 0 ≤ x) (k : y ≤ x) : x*y ≤ x^2 := by
  nlinarith

theorem bpckz_root (x y : ℝ) (h : 0 ≤ x) (k : x ≤ y) :
    x ≤ Real.sqrt x * Real.sqrt y := by
  simpa [Real.mul_self_sqrt h] using
    mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt k) (Real.sqrt_nonneg x)

theorem bpckz_margin (s : ℝ) (h : 5599/100 ≤ s) :
    let k := s-16
    let p := 4*k-85
    let y := 3*k-85-1/2
    7*k-170 = p+y+1/2 ∧ 4*(2*s-107)-(y+1)/2 ≥ 437/200 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bpckz_ratio
#print axioms B33.bpckz_tail
#print axioms B33.bpckz_root
#print axioms B33.bpckz_margin
