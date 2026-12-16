import Mathlib

namespace B33

theorem spbl_patch (x y : ℂ) :
    Complex.normSq (x+y) + Complex.normSq (x-y) =
      2 * (Complex.normSq x + Complex.normSq y) := by
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im]
  ring

theorem spbl_floor (a b d : ℝ) (ha : -d ≤ a) (hb : b ≥ 0) :
    -(d+b) ≤ a := by linarith

theorem spbl_tail (x y : ℝ) (hx : -1 ≤ x) (hy : 0 ≤ y) :
    |x*y - (if 1 < x then x*y else 0)| ≤ y := by
  split
  · simpa
  · rename_i h
    rw [sub_zero, abs_mul, abs_of_nonneg hy]
    exact mul_le_of_le_one_left hy (abs_le.mpr ⟨hx,le_of_not_gt h⟩)

theorem spbl_entry (x a b t : ℝ) (ht : 0 < t) (ha : t ≤ a) (hb : t ≤ b) :
    x^2/(a*b) ≤ x^2/t^2 := by
  apply div_le_div_of_nonneg_left (sq_nonneg _) (by positivity)
  rw [sq]
  exact mul_le_mul ha hb ht.le (ht.le.trans ha)

theorem spbl_width (H j N r E : ℝ) (hH : H ≠ 0) (hj : j ≠ 0) (hn : N ≠ 0)
    (hr : r ≠ 0) (he : E ≠ 0) :
    (H^2*N/j)/(r*H*N/j*E)^2 = j/(N*r^2*E^2) := by
  field_simp

theorem spbl_total (Q j N r E : ℝ) (hj : j ≠ 0) :
    j^2*Q*(r*(Q/j)*N/j*E) = Q^2*N*r*E := by
  field_simp

theorem spbl_ranges :
    (11.0001-5.299+2*5.07 : ℚ) < 15.842 ∧
    (3*11.0001-5.299+2*5.07 : ℚ) < 37.842 ∧
    (5.299-5.07 : ℚ) > 0.22 := by norm_num

end B33

#print axioms B33.spbl_patch
#print axioms B33.spbl_floor
#print axioms B33.spbl_tail
#print axioms B33.spbl_entry
#print axioms B33.spbl_width
#print axioms B33.spbl_total
#print axioms B33.spbl_ranges
