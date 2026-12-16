import Mathlib

namespace B33
open Finset

theorem row_maximum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, |f i|) =
      ∑ i ∈ s, (if 0 ≤ f i then (1 : ℝ) else -1) * f i := by
  refine sum_congr rfl fun i _ => ?_
  by_cases hi : 0 ≤ f i
  · simp [hi, abs_of_nonneg hi]
  · simp [hi, abs_of_neg (lt_of_not_ge hi)]

theorem row_sign {a b x y z : ℝ} (hxy : x ≤ y) (hyz : y ≤ z)
    (hx : 0 ≤ a*x+b) (hz : 0 ≤ a*z+b) : 0 ≤ a*y+b := by
  rcases le_total 0 a with h | h
  · exact hx.trans (add_le_add_left (mul_le_mul_of_nonneg_left hxy h) b)
  · exact hz.trans (add_le_add_left (mul_le_mul_of_nonpos_left hyz h) b)

theorem short_factor_reserve {e : ℝ} (he : 0 < e) (hu : e < 1/10) :
    1-4*e/2+e/2+e/2 < 1 ∧ 1/2+e+e/2+e/2 < 1 ∧
    1-4*e/2+e/2 < 1 ∧ 1-e < 1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem large_prime_zero {p s D U n B : ℕ} (hm : p*s < n) (hp : n < p*D)
    (hs : s ≤ U) (hu : U ≤ B) : s < D ∧ s ≤ B := by
  exact ⟨lt_of_not_ge fun h => (hm.trans hp).not_ge (Nat.mul_le_mul_left _ h), hs.trans hu⟩

theorem sign_balance {ι : Type*} (s : Finset ι) (u v w : ι → ℝ) :
    (∑ i ∈ s, u i * (v i - w i)) - ∑ i ∈ s, u i * v i =
      -(∑ i ∈ s, u i * w i) := by
  simp only [mul_sub, sum_sub_distrib]
  ring

#print axioms row_maximum
#print axioms row_sign
#print axioms short_factor_reserve
#print axioms large_prime_zero
#print axioms sign_balance
end B33
