import Mathlib

namespace B33

theorem ryfo_measure (v t : ℝ) (hv : v ≠ 0) (ht : t ≠ 0) :
    (v*t)/v / (v*t) = 1/v := by field_simp

theorem ryfo_tail (m : ℕ) (hm : m ≤ 2) :
    37 ≤ 2*20-m-1 ∧ 37+m+1 ≤ 2*20 := by omega

theorem ryfo_length (u p M n Y Q J : ℝ) (s : ℝ)
    (hs : s^2 = u*p) (h : s ≠ 0) (hm : M ≠ 0)
    (hn : n ≠ 0) (hy : Y ≠ 0) (hq : Q ≠ 0) (hj : J ≠ 0) :
    (u*p)/(n/(M*s*Y)) = (Q^2/J)*(s/Q)^3*Y/(n/(M*Q*J)) := by
  rw [← hs]
  field_simp

theorem ryfo_parity (i j : ℕ) :
    (-1:ℂ)^(i+j)*(-1)^i = (-1)^j := by
  rw [pow_add, mul_right_comm, ← mul_pow]
  norm_num

theorem ryfo_crt (a b c d : ℂ) :
    (a+b)*(c-d)+(a-b)*(c+d) = 2*(a*c-b*d) := by ring

theorem ryfo_total (P T M Q u p : ℝ)
    (hp : p ≠ 0) (hu : u ≠ 0) (hM : M ≠ 0) (hQ : Q ≠ 0)
    (ht : T ≠ 0) (hP : P ≠ 0) :
    (P*T/(u*p))/(M*Q^2)*Q^2/(P*T) = 1/(M*u*p) := by field_simp

theorem ryfo_gap :
    (74.7 + 3*85 - 176 : ℚ) = 41.7 + 112 ∧
    (170 - (41.7+112) : ℚ) = 16.3 ∧
    (74 + 85 - (41.7+112) : ℚ) = 5.3 := by norm_num

end B33

#print axioms B33.ryfo_measure
#print axioms B33.ryfo_tail
#print axioms B33.ryfo_length
#print axioms B33.ryfo_parity
#print axioms B33.ryfo_crt
#print axioms B33.ryfo_total
#print axioms B33.ryfo_gap
