import Mathlib

namespace B33

theorem bflattr_pascal (n r a b : ℕ)
    (h : a ≤ n.choose (r+1)) (g : b ≤ n.choose r) :
    a+b ≤ (n+1).choose (r+1) := by
  rw [Nat.choose_succ_succ, Nat.add_comm a b]
  exact Nat.add_le_add g h

theorem bflattr_first (x y : ℤ) (hx : x = 0 ∨ x = 1) (hy : y = 0 ∨ y = 1) :
    x + (y - x*y) = max x y := by
  rcases hx with h|h <;> rcases hy with f|f <;> simp [h,f]

theorem bflattr_round (z y t m d : ℤ)
    (h : |z-t| ≤ m) (g : |z-m*y| ≤ d*m) :
    |m*y-t| ≤ (d+1)*m := by
  rw [abs_le] at *
  constructor <;> linarith

theorem bflattr_terms (r s b : ℝ) (hr : r ≤ 2*b*s)
    (hs : 1 ≤ s)
    (n : ℝ) (hn : 0 ≤ n) : n*r/s ≤ 2*b*n := by
  rw [div_le_iff₀ (by linarith : 0 < s)]
  nlinarith [mul_le_mul_of_nonneg_left hr hn]

theorem bflattr_window :
    (6:ℝ)*2*8*0.0025 < 0.25 ∧ (6:ℝ)*4*8*0.00125 < 0.25 ∧
    (2:ℝ)*2*6*0.00016 < 0.004 ∧ (2:ℝ)*4*6*0.00008 < 0.004 := by
  norm_num

end B33

#print axioms B33.bflattr_pascal
#print axioms B33.bflattr_first
#print axioms B33.bflattr_round
#print axioms B33.bflattr_terms
#print axioms B33.bflattr_window
