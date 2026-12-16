import Mathlib
namespace B33

def logPiece (H h : ℕ) (z : ℝ) : ℝ := if H < h then z else 0

theorem second_difference {H h x y : ℕ} (hx : 0 < x) (hy : 0 < y)
    (z s t : ℝ) (he : ¬(h ≤ H ∧ H < x*y*h)) :
    logPiece H h z - logPiece H (x*h) (z-s) - logPiece H (y*h) (z-t) +
      logPiece H (x*y*h) (z-s-t) = 0 := by
  have h1 : h ≤ x*h := Nat.le_mul_of_pos_left _ hx
  have h2 : h ≤ y*h := Nat.le_mul_of_pos_left _ hy
  have h3 : x*h ≤ x*y*h := Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ hy)
  have h4 : y*h ≤ x*y*h := Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_left _ hx)
  by_cases hh : H < h
  · simp only [logPiece, ite_eq_left hh, ite_eq_left (hh.trans_le h1), ite_eq_left (hh.trans_le h2),
      ite_eq_left (hh.trans_le (h1.trans h3))]
    ring
  · have hb : x*y*h ≤ H := by omega
    simp [logPiece,hh,not_lt.mpr hb,not_lt.mpr (h3.trans hb),not_lt.mpr (h4.trans hb)]

theorem cutoff_bracket {a v h x y B : ℕ} (hp : 0 < a*v)
    (he : h ≤ B/(a*v) ∧ B/(a*v) < x*y*h) :
    a*v*h ≤ B ∧ B < a*v*h*(x*y) := by
  constructor
  · rw [mul_comm]
    exact (Nat.le_div_iff_mul_le hp).mp he.1
  · rw [show a*v*h*(x*y) = x*y*h*(a*v) by ring]
    exact lt_of_not_ge (fun h' => he.2.not_ge ((Nat.le_div_iff_mul_le hp).mpr h'))

theorem scale_cost {b L t : ℝ} (hb : 0 < b) (h : b ≤ L) (ht : 2*t ≤ 1) :
    b*(L/b)^(2*t) ≤ L := by
  calc
    _ ≤ b*(L/b)^((1:ℝ)) := by
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le
        ((one_le_div hb).mpr h) ht) hb.le
    _ = L := by rw [Real.rpow_one]; field_simp

theorem layer_errors :
    (1/16:ℝ) + 1.5*0.5382 < 1 ∧
    (1/16:ℝ) + 2/3 + 0.04 + 0.01 < 1 ∧
    (1/3:ℝ) - 1/16 - 0.04 > 0.23 := by norm_num

theorem difference_budget :
    (2-0.043:ℝ)*0.015+0.00165*(1+7.2) < 0.043 ∧
    (2-0.043:ℝ)*0.005+0.0046*(1+6.2) < 0.043 ∧
    (4:ℝ)*0.022+2*0.007*(2+5)+0.03 < 1 := by norm_num

#print axioms second_difference
#print axioms cutoff_bracket
#print axioms scale_cost
#print axioms layer_errors
#print axioms difference_budget
end B33
