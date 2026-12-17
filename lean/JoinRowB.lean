import Mathlib

namespace B33

theorem bjoinrow_roots {F : Type*} [Field F] (x y w : F)
    (hw : w ≠ 0) (h : x^2*w = y^2*w) : x = y ∨ x = -y := by
  have h₁ := mul_right_cancel₀ hw h
  have h₂ : (x-y)*(x+y) = 0 := by linear_combination h₁
  rcases mul_eq_zero.mp h₂ with a | a
  · exact Or.inl (sub_eq_zero.mp a)
  · exact Or.inr (eq_neg_of_add_eq_zero_left a)

theorem bjoinrow_cross (a b c d x y z w : ℤ) :
    a*d*y*z - b*c*x*w =
    d*z*(a*y-b*x) + b*x*(d*z-c*w) := by ring

theorem bjoinrow_cap (D E H p R S : ℝ)
    (hd : 0 < D) (he : 0 < E) (hh : 0 < H) (hp : 0 < p)
    (hs : 0 ≤ S)
    (a : H*R/D ≤ p) (b : H*S/E ≤ p) :
    R*S/p^2 ≤ D*E/H^2 := by
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have h := mul_le_mul ((div_le_iff₀ hd).mp a) ((div_le_iff₀ he).mp b)
    (by positivity) (by positivity)
  nlinarith only [h]

theorem bjoinrow_ratio (H L K Q t u b : ℝ)
    (hh : 0 < H) (hl : 0 < L) (hk : 0 < K) (hq : 0 < Q) (hb : 0 < b) :
    (t^2*H^2*L^4*K)*(u^2*H^2*L^4*K)/(H*(H*K^3*L^2/(Q*b))^4) =
    (t*u)^2*Q^4*b^4/(H*K^10) := by
  field_simp

theorem bjoinrow_window (x y t s a c g d k p : ℝ)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (ht : t ≤ 112.0001)
    (hs : 53.3 ≤ s) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hd : d = x+2*y-2*a-c-g-s) (hk : k = s+x+y-t)
    (hp : p = 2*s-x-8*a-6*c-2*g) :
    4*x+4*p-d-10*k+2*0.1 < -0.098 := by
  linarith

end B33

#print axioms B33.bjoinrow_roots
#print axioms B33.bjoinrow_cross
#print axioms B33.bjoinrow_cap
#print axioms B33.bjoinrow_ratio
#print axioms B33.bjoinrow_window
