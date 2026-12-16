import Mathlib

namespace B33

theorem rr_bezout {m u v k : ℤ} (h : m*v + u*k = 1) (a : ℤ) :
    (-a*v)*m = a*k*u - a := by
  linear_combination -a * h

theorem rr_split {m u : ℝ} (hm : m ≠ 0) (hu : u ≠ 0)
    (v k a : ℝ) (h : m*v + u*k = 1) :
    -a*v/u = a*k/m - a/(u*m) := by
  field_simp
  linear_combination -a * h

theorem rr_change {F : Type*} [Field F] (p m a y : F)
    (hp : p ≠ 0) (hm : m ≠ 0) (hy : y ≠ 0) :
    (p*y/m) + (-a*p/m)/(p*y/m) = p*y/m - a/y := by
  field_simp
  ring

theorem rr_ratio {j r s : ℤ} (hj : j ≠ 0) (k N : ℤ)
    (h : (1+j*r)*(1+j*s) = 1 + j*N*k) :
    r+s+j*r*s = N*k := by
  apply mul_left_cancel₀ hj
  linear_combination h

theorem rr_grid {m u y p s k : ℝ} (hm : m ≠ 0) (hu : u ≠ 0)
    (h : p = s*u + m*k) :
    k*y/u = -s*y/m + p*y/(u*m) := by
  rw [h]
  field_simp
  ring

theorem rr_cost {q j t w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : 0 ≤ w) :
    let h := q-j
    let m := w + 3*j + 2*q-t
    q-m < -5.999 ∧ h > 73.99 ∧ t-q-2*j < 5.05 ∧
      w + 3*j + 3*q - t > 175.999 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms rr_bezout
#print axioms rr_split
#print axioms rr_change
#print axioms rr_ratio
#print axioms rr_grid
#print axioms rr_cost
end B33
