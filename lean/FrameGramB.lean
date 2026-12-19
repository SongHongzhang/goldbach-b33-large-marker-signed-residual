import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bframeg_factor (g K L : ℝ) (hg : g ≠ 0) (hk : K ≠ 0) (hl : L ≠ 0) :
    (g/K)/(g*L^2) = 1/(K*L^2) := by field_simp

theorem bframeg_fourth (n e : ℝ) (x : ℝ)
    (hn : 0 ≤ n) (he : 0 ≤ e) (h : x^2 ≤ n*e) :
    2*x ≤ n+e := by
  by_cases h1 : n+e < 2*x
  · nlinarith [sq_nonneg (n-e), mul_pos (sub_pos.mpr h1) (show 0 < 2*x+(n+e) by linarith)]
  · linarith

theorem bframeg_norm (s t a b : ℝ) :
    (s+t*(a+b))^2 ≤ 3*(s^2+t^2*(a^2+b^2)) := by
  nlinarith [sq_nonneg (s-t*a), sq_nonneg (s-t*b), sq_nonneg (t*a-t*b)]

theorem bframeg_mass (m f z : ℝ) (h : f^2 ≤ m*z^2) :
    (m*f)^2 ≤ m^3*z^2 := by
  calc
    _ = m^2*f^2 := by ring
    _ ≤ m^2*(m*z^2) := mul_le_mul_of_nonneg_left h (sq_nonneg m)
    _ = _ := by ring

theorem bframeg_exponents (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let j := (12.3:ℝ)
    let t := x/2-d/4-k+j/2
    p+t+(x-d)/2-k < -0.09 ∧ p+t+j-2*g-4*l < -7.5 ∧
    2*l+g > 16.89 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bframeg_factor
#print axioms B33.bframeg_fourth
#print axioms B33.bframeg_norm
#print axioms B33.bframeg_mass
#print axioms B33.bframeg_exponents
