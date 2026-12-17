import Mathlib

namespace B33

theorem bfcvz_shift (a b c d m n : ℤ) (h : a+b=c+d)
    (h₁ : m ∣ a) (h₂ : m ∣ c) (h₃ : n ∣ b) (h₄ : n ∣ d) :
    m ∣ a-c ∧ n ∣ a-c := by
  refine ⟨dvd_sub h₁ h₂, ?_⟩
  rw [show a-c=d-b by omega]
  exact dvd_sub h₄ h₃

theorem bfcvz_common (m n w z : ℕ) (h : m ∣ w) (k : n ∣ w)
    (hw : 0 < w) (hz : w ≤ z) : Nat.lcm m n ≤ z :=
  le_trans (Nat.le_of_dvd hw (Nat.lcm_dvd h k)) hz

theorem bfcvz_cover (x y d k a b : ℝ) (hx : 0 ≤ x)
    (ha : a ≤ 2*x) (hb : b ≤ 2*y) (h : x*y ≤ d*k)
    (hb' : 0 ≤ b) : a*b ≤ 4*d*k := by
  nlinarith [mul_le_mul_of_nonneg_right ha hb', mul_le_mul_of_nonneg_left hb hx]

theorem bfcvz_budget (s : ℝ) (h : 5599/100 ≤ s) :
    let k := s-16
    let p := 4*k-85
    let f := k+1/2
    let y := p-f
    7*k-2*85-2*p = -k ∧ 4*k-85-2*p = -p ∧ y+f/2-p ≤ -(20245/1000) := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bfcvz_shift
#print axioms B33.bfcvz_common
#print axioms B33.bfcvz_cover
#print axioms B33.bfcvz_budget
