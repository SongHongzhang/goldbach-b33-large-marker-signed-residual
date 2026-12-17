import Mathlib

namespace B33

theorem bdqrz_ratio {F : Type*} [Field F] (k a w z t : F)
    (hk : k ≠ 0) (hz : z ≠ 0) (g : k*w=t^2*a*z) :
    w/z=t^2*(a/k) := by
  field_simp
  linear_combination g

theorem bdqrz_transfer {F : Type*} [Field F] (x y r t u : F)
    (h : y=r*x+t) : u^2*y=r*(u^2*x)+u^2*t := by rw [h]; ring

theorem bdqrz_variance (q n x a : ℝ) (h : 0 ≤ x) (g : n ≤ q) :
    n*x-a^2 ≤ q*x := by nlinarith

theorem bdqrz_tail (r v d : ℝ) (hd : 0 < d) (hv : d*r^2 ≤ v) : r^2 ≤ v/d :=
  (le_div_iff₀ hd).mpr (by linarith)

theorem bdqrz_ranges (s : ℝ) (h : 5599/100 ≤ s) (g : s ≤ 56) :
    let p := 4*s-149
    85/2-p ≤ -3246/100 ∧ (85+24)/2-p ≤ -2046/100 ∧ 2*p-85 ≤ 65 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bdqrz_ratio
#print axioms B33.bdqrz_transfer
#print axioms B33.bdqrz_variance
#print axioms B33.bdqrz_tail
#print axioms B33.bdqrz_ranges
