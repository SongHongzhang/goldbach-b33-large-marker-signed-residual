import Mathlib

namespace B33

theorem bpowloop_cut (a b : ℕ) (h : a+b = 12) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    a ≤ 10 ∧ b ≤ 10 ∧ (a-2)+(b-2) = 8 := by omega

theorem bpowloop_exp (a b t u : ℝ) (ha : a-2=8*t) (hb : b-2=8*u)
    (h : a+b=12) :
    t+u=1 ∧ (1-t)+(1-u)=1 ∧ (a-2+2*t)+(b-2+2*u)=10 := by
  constructor
  · linarith
  constructor <;> linarith

theorem bpowloop_absorb (x z r n : ℝ) (hx : 0 ≤ x) (h : x^12 ≤ z+r*n*x^10) :
    x^12 ≤ 2*z ∨ x^2 ≤ 2*r*n := by
  rcases hx.eq_or_lt with h0 | hp
  · subst x
    norm_num at h ⊢
    exact Or.inl (by linarith)
  by_cases hh : x^2 ≤ 2*r*n
  · exact Or.inr hh
  have hh' := mul_lt_mul_of_pos_right (lt_of_not_ge hh) (pow_pos hp 10)
  left
  linarith

theorem bpowloop_norm (d n u : ℝ) (hn : 0 < n) (hu : 0 < u) :
    n*(d/n)^6/u^12 = d^6/(n^5*u^12) := by field_simp

theorem bpowloop_center :
    (6*221 - 5*73 - 12*81 : ℝ) = -11 ∧
    (5*221 - 4*73 - 10*81 : ℝ) = 3 := by norm_num

end B33

#print axioms B33.bpowloop_cut
#print axioms B33.bpowloop_exp
#print axioms B33.bpowloop_absorb
#print axioms B33.bpowloop_norm
#print axioms B33.bpowloop_center
