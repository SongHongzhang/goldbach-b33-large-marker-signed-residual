import Mathlib

namespace B33

theorem pc_spread {x y : ℝ} (a : 0.0392 < x) (b : x ≤ 0.0625)
    (c : 0.0392 < y) (d : y ≤ 0.0625) : |x-y| < 0.0233 := by
  rw [abs_lt]
  constructor <;> linarith

theorem pc_gap {x y a b : ℝ} (h : |x-y| < 0.0233) (d : 0.03935 ≤ b-a)
    (hx : x < a ∨ b < x) (hy : y < a ∨ b < y) :
    (x < a ↔ y < a) ∧ (b < x ↔ b < y) := by
  rw [abs_lt] at h
  rcases hx with h1|h1 <;> rcases hy with h2|h2 <;>
    constructor <;> constructor <;> intro <;> linarith

theorem pc_short {a b x d i t s : ℝ}
    (hab : a+b < d+0.00005)
    (ha : t-(d+x+i+0.00005) < a) (hb : t-(d+x+i+0.00005) < b)
    (ht : 0.24995 ≤ t) (hd : d ≤ 0.0855) (hi : i ≤ 0.0625)
    (hs : s < 0.003395) : 0.05573 < x-s := by linarith

theorem pc_pair {l t x y : ℝ} (ha : l ≤ 0.125) (hb : x ≤ 0.0625)
    (hc : y ≤ 0.0625) (ht : 0.24995 ≤ t) (hl : t < l+x+y) :
    0.06245 < x ∧ 0.06245 < y ∧ 0.12495 < l ∧ t < 0.25 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem pc_balance {v : ℝ} (h : min 0.2631 (0.24995+v/4) < 0.25) :
    v < 0.0002 := by
  rcases lt_or_ge v 0.0002 with hl|hl
  · exact hl
  · exact False.elim ((not_le.mpr h) (le_min (by norm_num) (by linarith)))

theorem pc_five {m x q i u l : ℝ} (hl : 0.12495 < l)
    (hh : l+i < m+x+q+i-1+0.00005)
    (hv : |m+x-q-i| < 0.0002) (hs : m+q ≤ 1.0855)
    (hx : 0.06245 < x) (hx' : x ≤ 0.0625) (hi : i ≤ 0.0625)
    (hi' : 0.06245 < i) (hu : 5*0.06245 < u) (hu' : u ≤ 5*0.0625) :
    0.21055 < m-u ∧ m-u < 0.24995 := by
  rw [abs_lt] at hv
  constructor <;> linarith

theorem pc_sum {ι : Type*} (s : Finset ι) (u : ι → ℝ) (k m q : ℝ) :
    (∑ i ∈ s, k*q*(m-u i)) = k*q*(s.card*m-∑ i ∈ s, u i) := by
  rw [← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul]

end B33

#print axioms B33.pc_spread
#print axioms B33.pc_gap
#print axioms B33.pc_short
#print axioms B33.pc_pair
#print axioms B33.pc_balance
#print axioms B33.pc_five
#print axioms B33.pc_sum
