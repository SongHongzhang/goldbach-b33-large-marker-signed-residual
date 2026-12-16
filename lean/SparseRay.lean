import Mathlib

namespace B33

open scoped BigOperators

theorem sry_rect (a b c d : ℂ) :
    a+b = (a+d)+(c+b)-(c+d) := by ring

theorem sry_triangle (a b c d : ℂ) :
    ‖a+b‖ ≤ ‖a+d‖ + ‖c+b‖ + ‖c+d‖ := by
  calc
    _ = ‖(a+d)+(c+b)-(c+d)‖ := congrArg norm (sry_rect a b c d)
    _ ≤ _ := (norm_sub_le _ _).trans (add_le_add_left (norm_add_le _ _) _)

theorem sry_sparse {ι κ : Type} [Fintype ι] [Fintype κ]
    (s z : ι → κ → ℝ) (a : ι → ℝ) (b : κ → ℝ) (c δ : ℝ)
    (hs : ∀ i j, 0 ≤ s i j) (ha : ∀ i, 0 ≤ a i) (hb : ∀ j, 0 ≤ b j)
    (hc : 0 ≤ c) (hz : ∀ i j, z i j ≤ a i + b j + c)
    (hr : ∀ i, ∑ j, s i j ≤ δ * Fintype.card κ)
    (ht : ∀ j, ∑ i, s i j ≤ δ * Fintype.card ι) :
    ∑ i, ∑ j, s i j * z i j ≤
      (∑ i, (a i + c) * (δ * Fintype.card κ)) +
      ∑ j, b j * (δ * Fintype.card ι) := by
  calc
    _ ≤ ∑ i, ∑ j, ((a i+c)*s i j + b j*s i j) := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      convert mul_le_mul_of_nonneg_left (hz i j) (hs i j) using 1
      ring
    _ = (∑ i, (a i+c) * ∑ j, s i j) + ∑ j, b j * ∑ i, s i j := by
      simp only [Finset.sum_add_distrib, Finset.mul_sum]
      congr 1
      exact Finset.sum_comm
    _ ≤ _ := add_le_add
      (Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hr i) (add_nonneg (ha i) hc))
      (Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (ht j) (hb j))

theorem sry_gain (A Z I C δ : ℝ) (hI : I ≤ 3*δ*Z)
    (hC : A-I+(Z-I) ≤ C) :
    A+(1-6*δ)*Z ≤ C := by linarith

theorem sry_strict (Z δ : ℝ) (hz : 0 < Z) (hd : δ < 1/6) :
    0 < (1-6*δ)*Z := by
  exact mul_pos (by linarith) hz

theorem sry_square (a z r : ℝ) :
    a^2+z^2-2*r*a*z = (1-r^2)*a^2 + (z-r*a)^2 := by ring

theorem sry_width :
    (41.7 + 112 - 2*85 : ℚ) = -16.3 ∧
    (2*84.9999 - 41.7 - 112.0003 : ℚ) > 16.29 := by norm_num

end B33

#print axioms B33.sry_rect
#print axioms B33.sry_triangle
#print axioms B33.sry_sparse
#print axioms B33.sry_gain
#print axioms B33.sry_strict
#print axioms B33.sry_square
#print axioms B33.sry_width
