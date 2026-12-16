import Mathlib

namespace B33

theorem ra_switch (a b s t : ℂ) :
    (a+b)+(s+t) = (a+s)+(b+t) := by ring

theorem ra_project (x y : ℂ) (h : y=x ∨ y= -x) (hx : x ≠ 0) :
    (x*x + x*y)/2 = if y=x then x*y else 0 := by
  rcases h with rfl|rfl
  · simp only [↓reduceIte]
    ring
  · have hn : -x ≠ x := by
      intro h
      apply hx
      linear_combination -h/2
    simp only [hn, ↓reduceIte]
    ring

theorem ra_pure (x : ℂ) (h : star x = -x) : star (-x) = x := by
  rw [star_neg, h, neg_neg]

theorem ra_real (x : ℂ) (hx : star x=x) (h : x ≠ 0) : star (-x) ≠ x := by
  rw [star_neg,hx]
  intro he
  apply h
  linear_combination -he/2

theorem ra_root (x t s : ℂ) :
    let a := s+x
    let b := s-x
    let c := s+t
    (b-a)/2 = -x ∧ (c-a)/2 = (t-x)/2 ∧ (b-c)/2 = (-t-x)/2 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> ring

theorem ra_disc (x T : ℂ) :
    -((2*x)*(x-Complex.I*T)*(-x-Complex.I*T))^2 =
    -4*x^2*(T^2+x^2)^2 := by
  have h : (x-Complex.I*T)*(-x-Complex.I*T)= -(T^2+x^2) := by
    linear_combination T^2 * Complex.I_sq
  rw [mul_assoc, h]
  ring

theorem ra_conv (x s a b c d : ℂ) :
    (x+s)*a + (x-s)*b + (x-s)*c + (x+s)*d =
    x*((a+d)+(b+c)) + s*((a+d)-(b+c)) := by ring

theorem ra_phase (x t r v p u : ℂ) :
    (x+t/3)*r+(x-t/3)*v+t*(p-u) =
    x*(r+v) + t/3*(r-v+3*p-3*u) := by ring

end B33

#print axioms B33.ra_switch
#print axioms B33.ra_project
#print axioms B33.ra_pure
#print axioms B33.ra_real
#print axioms B33.ra_root
#print axioms B33.ra_disc
#print axioms B33.ra_conv
#print axioms B33.ra_phase
