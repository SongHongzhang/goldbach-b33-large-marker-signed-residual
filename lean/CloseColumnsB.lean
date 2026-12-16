import Mathlib

namespace B33

theorem bccnz_cover (a b L : ℕ) (hL : 0 < L) (h : b ≤ a+L) :
    a/L*L ≤ a ∧ b < a/L*L+2*L := by
  have hm := Nat.mod_lt a hL
  have hd := Nat.mod_add_div a L
  rw [Nat.mul_comm L (a/L)] at hd
  omega

theorem bccnz_holder (a b c d : ℝ) :
    4 * (a*b*c*d)^2 ≤ a^8 + b^8 + c^8 + d^8 := by
  linarith only [sq_nonneg (a^4-b^4), sq_nonneg (c^4-d^4),
    sq_nonneg (a^2*b^2-c^2*d^2)]

theorem bccnz_mass (x y : ℝ) : x^4*y^4*y^4*y^4 = (x*y^3)^4 := by ring

theorem bccnz_sum (r P D : ℝ) (hr : r ≠ 0) (hD : D ≠ 0) :
    (D/r) * (P*r/D + (P*r/D)^2) = P + P^2*r/D := by
  field_simp

theorem bccnz_range (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let c := 4*s-149
    2*c-44+34-(s-16) ≤ 3*c/2-11-0.75-0.75 ∧
      c ≤ 3*c/2-11-0.75-0.75 ∧ 4*(s-16) < 2*85 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bccnz_cover
#print axioms B33.bccnz_holder
#print axioms B33.bccnz_mass
#print axioms B33.bccnz_sum
#print axioms B33.bccnz_range
