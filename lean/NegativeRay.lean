import Mathlib

namespace B33

theorem nry_shift (x h j : ℂ) :
    1+x+(j-x+2*h) = 1+j+2*h ∧
    j-(j-x+2*h)+x = 2*x-2*h ∧
    j-(j-x+2*h)-x = -2*h := by
  constructor
  · ring
  constructor <;> ring

theorem nry_far (b c h k t x : ℂ) :
    ((x-2*h+t)/2 - (1+2*c-2*k-x+t)/2) +
    ((x-2*k-t)/2 - (1+2*b-2*h-x-t)/2) = 2*x-1-b-c := by ring

theorem nry_weight (T L : ℝ) (m h k r : ℕ) :
    (L/T)^m*(T⁻¹)^(2*h+2*k)*(T⁻¹)^r =
      L^m*(T⁻¹)^(m+2*h+2*k+r) := by
  simp only [div_eq_mul_inv, mul_pow, pow_add]
  ring

theorem nry_zero (m h k r : ℕ) (f : ℕ → ℂ)
    (hf : ∀ a, a ≤ m+2*h+2*k+r → f a = if a = m then 1 else 0) :
    f (m+2*h+2*k+r) = if h = 0 ∧ k = 0 ∧ r = 0 then 1 else 0 := by
  rw [hf _ le_rfl]
  split_ifs <;> first | rfl | omega

theorem nry_center (s t a b : ℂ) :
    (s-a)*(t-b)-s*t = -a*t-b*s+a*b := by ring

theorem nry_budget :
    (130 + 2*(1/100)*16.321 - 10*27 : ℚ) < -139 ∧
    (-74.6997 - 2*10.9999 + 16.302 : ℚ) < -80 ∧
    (2*84.9999 - 11.0001 - 175.93 - 50 : ℚ) > -67 := by norm_num

end B33

#print axioms B33.nry_shift
#print axioms B33.nry_far
#print axioms B33.nry_weight
#print axioms B33.nry_zero
#print axioms B33.nry_center
#print axioms B33.nry_budget
