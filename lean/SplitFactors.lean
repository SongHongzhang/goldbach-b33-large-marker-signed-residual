import Mathlib

namespace B33

open Finset

namespace Split

def lower (F : ℕ → ℕ → ℂ) (a i : ℕ) : ℂ := if i ≤ a then F a i else 0
def upper (F : ℕ → ℕ → ℂ) (b i : ℕ) : ℂ := if i < b then F i b else 0
def point (a i : ℕ) : ℂ := if a = i then 1 else 0

end Split

open Split

theorem bsfzx_pair (F : ℕ → ℕ → ℂ) (a b N : ℕ) (ha : a < N) (hb : b < N) :
    (∑ i ∈ range N, (lower F a i * point b i + point a i * upper F b i)) = F a b := by
  rw [sum_add_distrib]
  have h₁ : (∑ i ∈ range N, lower F a i * point b i) = lower F a b := by
    rw [sum_eq_single_of_mem b (mem_range.mpr hb)]
    · simp [point]
    · intro i _ hi
      simp [point, Ne.symm hi]
  have h₂ : (∑ i ∈ range N, point a i * upper F b i) = upper F b a := by
    rw [sum_eq_single_of_mem a (mem_range.mpr ha)]
    · simp [point]
    · intro i _ hi
      simp [point, Ne.symm hi]
  rw [h₁, h₂]
  by_cases h : b ≤ a
  · simp [lower, upper, h, not_lt.mpr h]
  · simp [lower, upper, h, lt_of_not_ge h]

theorem bsfzx_axes (G : ℕ → ℂ) (h : G 0 = 1) (a b : ℕ) :
    (a = 0 ∨ b = 0) → G (a+b) - G a * G b = 0 := by
  rintro (rfl|rfl) <;> simp [h]

theorem bsfzx_local (n k : ℕ) (h : k ≤ n) (p X : ℂ) :
    p^n * X^n = (p*X)^k * (p*X)^(n-k) := by
  rw [← pow_add, Nat.add_sub_of_le h, mul_pow]

theorem bsfzx_scale (u v A B : ℂ) (hv : v ≠ 0) (hu : u ≠ 0) :
    u / (u*v) * A * B = A * B / v := by field_simp

theorem bsfzx_support (t c : ℚ) (ht : t ≤ 112.0001) (hc : c ≤ 0.001) :
    t+c < 112.02 ∧ t+c-2*84.99999-10.99999 < -68 ∧
    t+c ≤ 112.002 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bsfzx_pair
#print axioms B33.bsfzx_axes
#print axioms B33.bsfzx_local
#print axioms B33.bsfzx_scale
#print axioms B33.bsfzx_support
