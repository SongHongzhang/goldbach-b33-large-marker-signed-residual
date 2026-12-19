import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bspecover_abs (x d : ℝ) (hd : 0 ≤ d) (hx : -d ≤ x) :
    |x| ≤ x+2*d := by rw [abs_le]; constructor <;> linarith

theorem bspecover_odd (x d : ℝ) (hx : -d ≤ x) (hd : 0 ≤ d) :
    |x|^9 ≤ x^9+2*d^7*x^2 := by
  by_cases h : 0 ≤ x
  · rw [abs_of_nonneg h]
    have g := mul_nonneg (pow_nonneg hd 7) (sq_nonneg x)
    linarith
  · rw [abs_of_neg (lt_of_not_ge h)]
    have u : -x ≤ d := by linarith
    have v := pow_le_pow_left₀ (by linarith : 0 ≤ -x) u 7
    have t := mul_le_mul_of_nonneg_right v (sq_nonneg x)
    linarith

theorem bspecover_cost (a b c : ℝ) (ha : 0 ≤ a) (hab : 2*b ≤ a)
    (h : a^7 ≤ c+b*a^6) : a^7 ≤ 2*c := by
  have g := mul_le_mul_of_nonneg_right hab (pow_nonneg ha 6)
  nlinarith

theorem bspecover_power (u : ℝ) :
    1/(7/u)+1/(7/(7-u))=1 := by
  field_simp
  ring

theorem bspecover_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    k < x/2-2.48 ∧
    p+x/2-3*k/2-l+(4*k-x-d)/18 < -0.158 := by
  constructor <;> linarith

end B33

#print axioms B33.bspecover_abs
#print axioms B33.bspecover_odd
#print axioms B33.bspecover_cost
#print axioms B33.bspecover_power
#print axioms B33.bspecover_window
