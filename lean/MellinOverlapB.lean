import Mathlib

namespace B33

theorem bmelov_lift (a b c d q : ℤ) (hd : q ∣ a*d-b*c)
    (h : |a*d-b*c| < |q|) : a*d = b*c := by
  by_contra ne
  exact (not_le.mpr h) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr ne)) (by simpa using hd))

theorem bmelov_high (x d k : ℝ) (hd : d ≤ k) (h : 2*k ≤ x) (hk : 0 ≤ k) :
    x^2 ≤ 4*(x-d)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ x-2*d by linarith)
    (show 0 ≤ 3*x-2*d by linarith)]

theorem bmelov_split (x a b d : ℝ) (_ha : 0 ≤ a) (_hb : 0 ≤ b)
    (hx : x ≤ a+b) (hd : 0 ≤ d) :
    d*x ≤ d*a+d*b := by
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left hx hd

theorem bmelov_spectral (s x y z a c g : ℝ) (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let d := x+2*y-2*a-c-g-s
    let p := 2*s-x-8*a-6*c-2*g
    let e := 2*x+2*p-d-2*l-4*k
    e+10.8+2*k-x < -3 ∧ e+5.4 < -3 ∧ e+10.8+x+4*l-d-2*k < -0.19 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bmelov_direct (s x y z a c g : ℝ) (hs0 : 53.3 ≤ s) (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let d := x+2*y-2*a-c-g-s
    let p := 2*s-x-8*a-6*c-2*g
    p+45.8-d-g-2*l < -0.16 ∧ p+45.8-d+(x-d)/2-k < -1.16 ∧
      2*l+g+(x-d)/2-k < 0.36 ∧
      p+x-d-2*k+(x+45.8-2*k)/2-l-g/2 < -4.5 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bmelov_lift
#print axioms B33.bmelov_high
#print axioms B33.bmelov_split
#print axioms B33.bmelov_spectral
#print axioms B33.bmelov_direct
