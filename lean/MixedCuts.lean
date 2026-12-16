import Mathlib

namespace B33

open Finset

theorem cut_orthogonal (p : ℝ) (hp : p ≠ 0) (a : ℝ) :
    (p*(p*(p*a-1)-1)-1)/p^2 = p*a - 1 - 1/p - 1/p^2 := by
  field_simp

theorem cut_average {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    (c : ℝ) (h : ∀ i ∈ s, w i ≤ c) :
    ∑ i ∈ s, w i ≤ s.card * c := by
  simpa using sum_le_sum h

theorem cut_local {p : ℝ} (hp : 2 ≤ p) :
    |-1 - 1/p - 1/p^2| ≤ 2 ∧ |p - 1 - 1/p - 1/p^2| ≤ p := by
  have h0 : 0 < p := by linarith
  have h1 : 1/p ≤ 1/2 := by rw [div_le_div_iff₀ h0 (by norm_num)]; linarith
  have h2 : 1/p^2 ≤ 1/2 := by rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have h3 : 0 ≤ 1/p := by positivity
  have h4 : 0 ≤ 1/p^2 := by positivity
  simp only [abs_le]
  constructor <;> constructor <;> linarith

theorem cut_density {g d e : ℝ} (hg : 0 < g) (hd : 0 < d) (he : 0 < e) :
    1/g^2 * (1/g) * 1/d * (1/e^3) * (1/(d*e))^2 = 1/(g^3*d^3*e^5) := by
  field_simp

theorem cut_budget {m l q j : ℝ}
    (hm : |m-80| ≤ 0.01) (hl : |l-32| ≤ 0.01)
    (hq : |q-85| ≤ 0.01) (hj : |j-11| ≤ 0.01) :
    2*m+2*l-2*q-2*j-(j+l) ≤ -10 ∧
    2*m+2*l-2*q-2*j-q/2 ≤ -10 ∧
    m+2*l-3*q/2-j ≤ 5.56 ∧
    26.95 ≤ q+2*j-m ∧ q+2*j-m ≤ 27.05 ∧
    2*m+l-2*q-2*j ≤ 0.07 ∧ m+2*l-3*(q+j)/2 ≤ 0.07 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

theorem cut_remaining {g d e h u : ℝ} (hd : 0 ≤ d) (hg : d ≤ g) (he : 0 ≤ e)
    (hu : 26.95 ≤ u) (h1 : 3*g+3*d+5*e < 12)
    (h2 : u-g-6+(3*g+3*d+5*e)/2 < h) :
    g < 4 ∧ d < 2 ∧ d+e < 2.4 ∧ 20.95 < h := by
  repeat' apply And.intro
  all_goals linarith

#print axioms cut_orthogonal
#print axioms cut_average
#print axioms cut_local
#print axioms cut_density
#print axioms cut_budget
#print axioms cut_remaining
end B33
