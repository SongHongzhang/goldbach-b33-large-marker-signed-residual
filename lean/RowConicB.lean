import Mathlib

namespace B33

theorem brcnz_poles {F : Type} [Field F] (a b c d t : F)
    (h : (b-a)*c*d = t*(d-c)*a*b) (ha : a = 0) (hb : b ≠ 0) :
    c = 0 ∨ d = 0 := by
  rw [ha] at h
  simpa [mul_eq_zero, hb] using h

theorem brcnz_scale {F : Type} [Field F] (t w r : F)
    (h₁ : w = r*t*w) (h₂ : t = r*t*w) : t = w := h₂.trans h₁.symm

theorem brcnz_linear {F : Type} [Field F] (a b c d x y : F)
    (h : a*x+b*y=0) (g : c*x+d*y=0) (hy : y ≠ 0) :
    a*d=b*c := by
  have hh : (a*d-b*c)*y = 0 := by linear_combination a*g - c*h
  exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hy)

theorem brcnz_shape (X Y M p : ℝ)
    (h : X*Y=M) (hY : 1 ≤ Y) (hX : Y ≤ X)
    (hp : 0 < p) (hM : M ≤ p^2) :
    Y^2 ≤ M ∧ X ≤ M ∧ (M/p)^2 ≤ M := by
  have hx : 0 ≤ X := by linarith
  have hm : 0 ≤ M := by nlinarith
  refine ⟨by nlinarith, by nlinarith, ?_⟩
  rw [div_pow, div_le_iff₀ (sq_pos_of_pos hp)]
  nlinarith [mul_le_mul_of_nonneg_left hM hm]

theorem brcnz_cost (a : ℝ) (h : 17 ≤ a) (g : a ≤ 17.02) :
    3*a-11 ≤ 4*a-22 ∧
    2*a+a/2 ≤ 4*a-22 ∧
    3*a-11 ≤ 2*a+a/2 ∧ a < 22 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brcnz_poles
#print axioms B33.brcnz_scale
#print axioms B33.brcnz_linear
#print axioms B33.brcnz_shape
#print axioms B33.brcnz_cost
