import Mathlib

namespace B33

theorem bslotgram_phase (r x t h j : ℝ) :
    r*x+t+(r-1)*(j+h) = (r*x+t+(r-1)*j)+(r-1)*h := by ring

theorem bslotgram_sym (a b : ℝ) : (a-b)^2 ≤ 2*(a^2+b^2) := by
  nlinarith [sq_nonneg (a+b)]

theorem bslotgram_moment (m : ℕ) (h : 1 ≤ m) (a b : ℝ)
    (h₁ : 0 ≤ a) (h₂ : a ≤ b) :
    a^(2*m-2) ≤ b^(2*m-2) ∧ 2*m-2+2=2*m := by
  exact ⟨pow_le_pow_left₀ h₁ h₂ _, by omega⟩

theorem bslotgram_cut (full f g i t : ℝ) :
    (full-f-g+i)-t = (full-t)-f-g+i := by ring

theorem bslotgram_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    11.9+k+4*l+(2*d+2*k-x)-d-2*u < -20 ∧
    2*x+4*p-7*k+2*(11.9-l) < -0.17 ∧
    (11.9:ℝ)+4-16.74 < -0.8 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bslotgram_phase
#print axioms B33.bslotgram_sym
#print axioms B33.bslotgram_moment
#print axioms B33.bslotgram_cut
#print axioms B33.bslotgram_window
