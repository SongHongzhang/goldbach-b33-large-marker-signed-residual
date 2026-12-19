import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem bfourarc_near (a b w u v d g : ℝ)
    (hb : b ≤ 2*a) (hb0 : 0 ≤ b)
    (hd : 0 ≤ d) (hw : w ≤ u+d)
    (hg : g ≤ a*d) (hn : a*v-b*w ≤ g) :
    a*v-b*u ≤ 3*a*d := by
  have i := mul_le_mul_of_nonneg_left hw hb0
  have h := mul_le_mul_of_nonneg_right hb hd
  linarith

theorem bfourarc_weight (n x : ℝ) (hn : n ≠ 0) :
    (x^8/n^3)*n^3=(x^2)^4 := by field_simp

theorem bfourarc_absorb (s t : ℝ) :
    0 ≤ 3*s^4-4*s^3*t+t^4 := by
  have h := mul_nonneg (sq_nonneg (s-t)) (add_nonneg
    (sq_nonneg (s+t)) (mul_nonneg (by linarith : (0:ℝ) ≤ 2) (sq_nonneg s)))
  linarith

theorem bfourarc_split (a z : ℝ) :
    (a+z)^4 ≤ 8*(a^4+z^4) := by
  have h := mul_nonneg (sq_nonneg (a-z))
    (add_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 5) (sq_nonneg (a+z)))
    (mul_nonneg (by linarith : (0:ℝ) ≤ 2) (add_nonneg (sq_nonneg a) (sq_nonneg z))))
  linarith

theorem bfourarc_cost (q h k r m : ℝ)
    (hh : h ≠ 0) (hk : k ≠ 0) (hr : r ≠ 0) :
    (q*k^6+r*q^2*m^3)/r/(h*k^2) =
    q*k^4/(r*h)+q^2*m^3/(h*k^2) := by field_simp

theorem bfourarc_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :

    d+3 < x ∧ k < 50.6 ∧
    p-l-k+(x-d)/4+15 < -0.10 ∧
    p-l-k/2+(x-d-3)/8 < -0.10 ∧
    p-l-k+(2*x+3*50.6-d-2*k)/8 < -0.10 ∧
    p-l+(x-3*k)/2 < -0.10 ∧ p-l-k/2 < -0.10 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bfourarc_near
#print axioms B33.bfourarc_weight
#print axioms B33.bfourarc_absorb
#print axioms B33.bfourarc_split
#print axioms B33.bfourarc_cost
#print axioms B33.bfourarc_window
