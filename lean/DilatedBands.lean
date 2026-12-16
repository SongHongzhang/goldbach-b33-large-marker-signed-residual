import Mathlib

namespace B33

theorem band_interpolation {p q M m C : ℝ} (hp : 0 ≤ p) (hq : 0 < q)
    (hm : |m| ≤ C*M) (hu : p*C*M ≤ q/8) : |p*m/q| ≤ 1/8 := by
  rw [abs_div, abs_mul, abs_of_pos hq, abs_of_nonneg hp, div_le_iff₀ hq]
  linarith [mul_le_mul_of_nonneg_left hm hp]

theorem band_unique {u : ℝ} {r s : ℤ}
    (hr : |u-r| < 1/3) (hs : |u-s| < 1/3) : r = s := by
  rw [abs_lt] at hr hs
  have h₁ : (r : ℝ) < s+1 := by linarith
  have h₂ : (s : ℝ) < r+1 := by linarith
  have h₃ : r < s+1 := by exact_mod_cast h₁
  have h₄ : s < r+1 := by exact_mod_cast h₂
  omega

theorem band_phase {p q j : ℝ} (hq : q ≠ 0) (hj : j ≠ 0)
    (m r a : ℝ) :
    (p*m/q-r)*(a/j) = (p*m-r*q)*a/(q*j) := by
  field_simp

theorem band_scale {F : Type*} [Field F] {p q j a : F}
    (hp : p ≠ 0) (hq : q ≠ 0) (hj : j ≠ 0) (ha : a ≠ 0)
    (b l : F) :
    b*l/(q^2*(p*a)) = (b/p)*l/(q^2*a) ∧
    b*l/j^3/p = (b/p)*l/j^3 := by
  constructor <;> field_simp

theorem band_det {F : Type*} [Field F] {j k : F}
    (hj : j ≠ 0) (hk : k ≠ 0) (a c p : F) :
    p*c/k - p*a/j = p*(c*j-a*k)/(j*k) := by
  field_simp

theorem band_budget {q j m n : ℝ}
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002) :
    4.99 < q-m ∧ q-m < 5.01 ∧
    n+2*j-(q+5*j-m) ≤ -5.98 ∧
    n+3*j-2*4.99-(q+5*j-m) ≤ -4.96 ∧
    n+3*j-2*4.99 < 55.04 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms band_interpolation
#print axioms band_unique
#print axioms band_phase
#print axioms band_scale
#print axioms band_det
#print axioms band_budget
end B33
