import Mathlib

namespace B33

theorem bcdwz_det (x y a b q : ℤ) (h : q ∣ x*b-y*a)
    (k : |x*b-y*a| < q) : x*b=y*a := by
  by_contra hn
  have hne : x*b-y*a ≠ 0 := sub_ne_zero.mpr hn
  exact (not_le_of_gt k) (Int.le_of_dvd (abs_pos.mpr hne) (by rcases le_total 0 (x*b-y*a) with ha|ha; rw [abs_of_nonneg ha]; exact h; rw [abs_of_nonpos ha]; exact dvd_neg.mpr h))

theorem bcdwz_cross (A C U V a b : ℤ) (hb : b ≠ 0) (h : b*A=a*C) (k : b*V=a*U) :
    A*U=C*V := by
  apply mul_left_cancel₀ hb
  calc
    _ = b*A*U := by ring
    _ = C*(b*V) := by rw [h,k]; ring
    _ = _ := by ring

theorem bcdwz_slope (D Y X t q a b : ℤ) (hb : b ≠ 0) (hq : q ≠ 0)
    (h : b*D=a) (k : b*X=a*Y) (r : D*Y=X+t*q) : t=0 := by
  have he : b*(t*q)=0 := by
    calc
      _ = (b*D)*Y-b*X := by rw [mul_assoc, r]; ring
      _ = 0 := by rw [h,k]; ring
  exact (mul_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hb)).resolve_right hq

theorem bcdwz_box (K L q : ℝ) (hK : 0 < K) (hL : 0 < L) :
    ((K*L)^2/q+K*L*K^2/q)*(K/L)=(K^3*L+K^4)/q := by
  field_simp

theorem bcdwz_norm (q H P J : ℝ) (hq : 0 < q) (hp : 0 < P) :
    (q/(H*P^2))*(J*P^2/q)=J/H := by field_simp

theorem bcdwz_range (s : ℝ) (a : 5599/100 ≤ s) (b : s ≤ 56) :
    64 < 2*(s-16) ∧ 2*(85-2*(s-16)) ≤ 1004/100 ∧
    ((23:ℝ)-64)/2 = -41/2 ∧ 4*(2*s-107) ≤ 20 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bcdwz_det
#print axioms B33.bcdwz_cross
#print axioms B33.bcdwz_slope
#print axioms B33.bcdwz_box
#print axioms B33.bcdwz_norm
#print axioms B33.bcdwz_range
