import Mathlib

namespace B33

theorem sl_split (b r l q : ℤ) (hb : b ≠ 0) :
    b^2 ∣ (l + b*q) - (1+b*r)*l ↔ b ∣ q-r*l := by
  rw [show l+b*q-(1+b*r)*l = b*(q-r*l) by ring, pow_two]
  exact mul_dvd_mul_iff_left hb

theorem sl_merge (b g r c t q h : ℤ)
    (ht : b ∣ q-r*t) (hc : r*c = b*g) :
    b ∣ q-r*(t+c*h) := by
  rw [show q-r*(t+c*h) = q-r*t-b*g*h by rw [← hc]; ring]
  exact dvd_sub ht (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)

theorem sl_back (b r t l q : ℤ) (ht : b ∣ q-r*t) (hl : b ∣ q-r*l) :
    b ∣ r*(l-t) := by
  rw [show r*(l-t) = (q-r*t)-(q-r*l) by ring]
  exact dvd_sub ht hl

theorem sl_gap (u p P l b q j k k' : ℤ)
    (hk : p-u = j*k) (hq : P*b*q = j*k') :
    (p+P*(l+b*q))-(u+P*l) = j*(k+k') := by
  linear_combination hk + hq

theorem sl_triangle (x y : ℝ) (hy : 0 ≤ y) :
    min x (x-y) - max 0 (-y) = x-y := by
  rw [min_eq_right (by linarith), max_eq_left (by linarith), sub_zero]

theorem sl_budget {q j t w z : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    let y := t-q-w-2*j-z
    y > 4.98 ∧ y < 10.21 ∧ z-(5.2+z) < -5.19 ∧
      z - y/2 ≤ -2.48 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms sl_split
#print axioms sl_merge
#print axioms sl_back
#print axioms sl_gap
#print axioms sl_triangle
#print axioms sl_budget
end B33
