import Mathlib

namespace B33

theorem bjhpz_factor (x y z : ℂ) :
    x * star y * (y * star z) = (x * star z) * (y * star y) := by ring

theorem bjhpz_edge (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bjhpz_absorb (x w d : ℝ) (h : x^2 ≤ w+d*x) :
    x^2 ≤ 2*w+d^2 := by
  nlinarith [sq_nonneg (x-d)]

theorem bjhpz_bound (L m n A T : ℝ) (h : L^2 ≤ m*A)
    (ht : A^2 ≤ n*T) : L^4 ≤ m^2*n*T := by
  have e := mul_self_le_mul_self (sq_nonneg L) h
  nlinarith [mul_le_mul_of_nonneg_left ht (sq_nonneg m)]

theorem bjhpz_count (r h z : ℝ) (hr : 0 < r) (hh : 0 < h) (hz : 0 < z)
    (lo : z/h ≤ r) (hi : r ≤ h) :
    (1+r*h/z)*(1+h/r) ≤ 4*h^2/z := by
  have e : 1 ≤ r*h/z := (one_le_div hz).mpr ((div_le_iff₀ hh).mp lo)
  have f : 1 ≤ h/r := (one_le_div hr).mpr hi
  calc
    _ ≤ (2*(r*h/z))*(2*(h/r)) := mul_le_mul (by linarith) (by linarith)
      (by linarith) (by linarith)
    _ = _ := by field_simp; norm_num

theorem bjhpz_margin (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let a := 129-2*s
    let c := 4*s-149
    let t := 2*s-107
    let h := 107-s
    11-a ≤ -6 ∧ (33+12+c)/2 ≤ c-11 ∧
    2*(85+11-h)-11-85 = 11-a ∧
    3*a+2*c-4*t = 517-6*s ∧ 4*t+2 ≤ 22 ∧
    85+37-h-2*(s-16) ≤ -8.99 ∧ 74-2*(s-16) ≤ -5.98 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bjhpz_factor
#print axioms B33.bjhpz_edge
#print axioms B33.bjhpz_absorb
#print axioms B33.bjhpz_bound
#print axioms B33.bjhpz_count
#print axioms B33.bjhpz_margin
