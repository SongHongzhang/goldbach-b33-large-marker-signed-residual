import Mathlib

namespace B33

theorem ec_lengths {x k u : ℝ}
    (hx : 5/7 < x) (hx' : x ≤ 35/48)
    (hk : 99/100 ≤ x+k) (hu : u ≤ 1/16) :
    13/25 < 2*k ∧ 13/20 < x-u ∧ 13/25 < x := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem ec_absorb {m z t a b : ℝ} (h : m*t ≤ z) (hz : z ≤ a+m*b)
    (hm : 0 ≤ m) (ht : b ≤ t/2) : m*t ≤ 2*a ∧ z ≤ 2*a := by
  have h' := mul_le_mul_of_nonneg_left ht hm
  constructor <;> nlinarith

theorem ec_small (s : Finset ℕ) (a v : ℕ → ℝ) (d : ℝ)
    (hd : 0 ≤ d) (h : ∀ i ∈ s, |a i| ≤ d ∨ |v i| ≤ d) :
    ∑ i ∈ s, (a i)^2 * (v i)^2 ≤
      d * ∑ i ∈ s, ((a i)^2 + (v i)^4) + d^2 * ∑ i ∈ s, (a i)^2 := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i hi
  rcases h i hi with ha | hv
  · have h₁ := mul_le_mul_of_nonneg_right ha (show 0 ≤ |a i| * (v i)^2 by positivity)
    have h₂ := mul_le_mul_of_nonneg_left (sq_nonneg (|a i| - (v i)^2)) hd
    have h₃ : 0 ≤ d^2 * (a i)^2 := by positivity
    have h₄ : 0 ≤ d * (|a i| * v i ^ 2) := by positivity
    rw [← sq_abs (a i)]
    nlinarith [sq_abs (a i)]
  · have h₁ := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hv 2) (sq_nonneg (a i))
    rw [sq_abs] at h₁
    nlinarith [show 0 ≤ d*((a i)^2+(v i)^4) by positivity]

theorem ec_normal {q x k u : ℝ} (hq : 0 < q) (hx : 0 ≤ x)
    (hk : 0 ≤ k) (hu : 0 ≤ u) (h : x*k ≤ q) :
    (x*k)^2/q*u ≤ q*u := by
  apply mul_le_mul_of_nonneg_right _ hu
  rw [div_le_iff₀ hq]
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ q+x*k by positivity)]

theorem ec_factor {p d v t : ℝ} (hp : 0 ≤ p) (hd : 0 ≤ d)
    (hp' : p ≤ 1) (hd' : d ≤ 1)
    (h : p ≤ t ∨ d ≤ t ∨ v ≤ t) : p*d ≤ t ∨ v ≤ t := by
  rcases h with h | h | h
  · exact Or.inl (le_trans (mul_le_of_le_one_right hp hd') h)
  · exact Or.inl (le_trans (mul_le_of_le_one_left hd hp') h)
  · exact Or.inr h

theorem ec_log (a : ℝ) (ha : 0 ≤ a) :
    6 + 4 + 3 + 2 + 1 + 4 - (a+24) ≤ -a ∧
    2 + 1 + 4 - (a+24) ≤ -a ∧ 0 < a+24 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.ec_lengths
#print axioms B33.ec_absorb
#print axioms B33.ec_small
#print axioms B33.ec_normal
#print axioms B33.ec_factor
#print axioms B33.ec_log
