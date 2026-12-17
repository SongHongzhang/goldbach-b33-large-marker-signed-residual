import Mathlib

namespace B33

theorem bspmir_rat (x y v w a b : ℤ)
    (h : b*(v*y-w*x)=a*x*y) :
    (a*x-b*v)*(a*y+b*w) = -(b^2*v*w) := by
  linear_combination -a*h

theorem bspmir_equiv (x y a c : ℤ) (hs : a ≠ 0) (ht : c ≠ 0)
    (h : a^2*x=c^2*y) :
    (x:ℚ)/(c:ℚ)^2=(y:ℚ)/(a:ℚ)^2 := by
  field_simp
  exact_mod_cast (by linear_combination h : x*a^2=c^2*y)

theorem bspmir_zero {a b c d : ℕ} (ha : a.Coprime b) (hc : c.Coprime d)
    (h : a*d=c*b) : a=c := by
  apply Nat.dvd_antisymm
  · apply ha.dvd_of_dvd_mul_right
    rw [← h]
    exact dvd_mul_right _ _
  · apply hc.dvd_of_dvd_mul_right
    rw [h]
    exact dvd_mul_right _ _

theorem bspmir_holder (x n y d m : ℝ)
    (h : x^2 ≤ n*y) (he : y^2 ≤ d*m) :
    x^4 ≤ n^2*d*m := by
  calc
    x^4 = (x^2)^2 := by ring
    _ ≤ (n*y)^2 := by
      exact pow_le_pow_left₀ (sq_nonneg _) h 2
    _ = n^2*y^2 := by ring
    _ ≤ n^2*(d*m) := mul_le_mul_of_nonneg_left he (sq_nonneg _)
    _ = _ := by ring

theorem bspmir_scales (s : ℝ) (hs : 5599/100 ≤ s) (ht : s ≤ 56) :
    let h := 107-s
    let k := s-16
    let a := 4*h+44-96
    let t := 96+2*k
    2*h+44 ≤ a ∧ 4*k-96 ≤ 2*k ∧
    k+(2*h+2*k+22-85)/2+(a+t)/4 ≤ 363/2 ∧
    2*k+3*(h+22)/4+11/4+t/4 ≤ 363/2 ∧
    363/2 < h+3*k+11 ∧ h+3*k+11 ≤ 182 ∧
    85+11+(h+3*k+11)-2*(h+2*k+22) = -28 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bspmir_rat
#print axioms B33.bspmir_equiv
#print axioms B33.bspmir_zero
#print axioms B33.bspmir_holder
#print axioms B33.bspmir_scales
