import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem bratiosieve_sample (a b : ℝ) : 2*a*b ≤ a^2+b^2 := by
  nlinarith [sq_nonneg (a-b)]

theorem bratiosieve_exception (q k d : ℝ)
    (hq : q ≠ 0) (hk : k ≠ 0) (hd : d ≠ 0) :
    q^2*k^4/(k*d)^4/q=q/d^4 := by field_simp

theorem bratiosieve_pairs (m k d b : ℝ)
    (hm : 0 < m) (hk : 0 ≤ k) (hd : 0 ≤ d) (h : k ≤ m*d)
    (hb : b*m^2 ≤ m*k^2+(m^2-m)*k*d) :
    b ≤ 2*k*d := by
  have u := mul_le_mul_of_nonneg_left h (mul_nonneg (le_of_lt hm) hk)
  have v := mul_nonneg (mul_nonneg (le_of_lt hm) hk) hd
  apply le_of_mul_le_mul_right _ (pow_pos hm 2)
  linarith

theorem bratiosieve_step (x y z n : ℝ)
    (hn : 0 < n) (hz : 0 ≤ z)
    (h : z ≤ x+y) : n*z^2 ≤ (n+1)*(x^2+n*y^2) := by
  have g := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hz h 2) hn.le
  nlinarith [sq_nonneg (x-n*y)]

theorem bratiosieve_digit (t s d : ℝ) (ht : 0 ≤ t)
    (h : t ≤ d*s) : t^2 ≤ d^2*s^2 := by
  rw [← mul_pow]
  exact pow_le_pow_left₀ ht h 2

theorem bratiosieve_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    4*k-2*x < -9.95 ∧ p+x-4*30.8 < -11 ∧
    p-l-k/2+(2*x-d-2*k+(k-30.8)/12)/10 < -0.008 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bratiosieve_sample
#print axioms B33.bratiosieve_exception
#print axioms B33.bratiosieve_pairs
#print axioms B33.bratiosieve_step
#print axioms B33.bratiosieve_digit
#print axioms B33.bratiosieve_window
