import Mathlib

namespace B33
open Finset

theorem conductor_weight {d e f g : ℝ} :
    d^3 / ((d*e)^2 * (f*g)) = (d/f) / (e^2*g) := by
  by_cases hd : d = 0
  · simp [hd]
  simp only [div_eq_mul_inv, mul_inv]
  have h : d^3*(d⁻¹)^2 = d := by field_simp
  linear_combination f⁻¹*(e⁻¹)^2*g⁻¹*h

theorem conductor_decay {d e R Y T : ℝ} (hd : 0 < d) (he : 0 < e)
    (hR : d*e ≤ 2*R) (hY : 0 ≤ Y) (hT : 0 < T) (hle : T ≤ e) :
    (d^2+Y)/e^3 ≤ 4*R^2/T^5 + Y/T^3 := by
  have hr : 0 ≤ 2*R := (mul_pos hd he).le.trans hR
  have h1 := pow_le_pow_left₀ (mul_pos hd he).le hR 2
  rw [add_div]
  apply add_le_add
  · rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc
      _ ≤ d^2*e^5 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hT.le hle 5) (sq_nonneg d)
      _ = (d*e)^2*e^3 := by ring
      _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right h1 (pow_nonneg he.le 3)]
  · exact div_le_div_of_nonneg_left hY (by positivity) (pow_le_pow_left₀ hT.le hle 3)

theorem conductor_count {ι : Type*} (s : Finset ι) (D : ι → ℝ)
    {t C : ℝ} (ht : 0 < t) (h : ∑ i ∈ s, (D i)^2 ≤ C)
    (hD : ∀ i ∈ s, t ≤ D i) : (s.card : ℝ) ≤ C/t^2 := by
  rw [le_div_iff₀ (by positivity)]
  apply le_trans _ h
  simpa using (sum_le_sum (s := s) (f := fun _ => t^2) (g := fun i => (D i)^2)
    (fun i hi => pow_le_pow_left₀ ht.le (hD i hi) 2))

theorem conductor_window {e y r : ℝ} (he : e ≤ 1/100000)
    (hy : y ≤ 7/11+900*e) (hr : 6/11-162*e ≤ r) :
    y < 2*r ∧ y-r ≤ 1/11+1062*e ∧ y-r < 0.102 := by
  constructor
  · linarith
  constructor <;> linarith

theorem conductor_point {x y r : ℝ}
    (hr : 0 < r)
    (h : x^2 ≤ r*(r^2*y)) : (x/r^2)^2 ≤ y/r := by
  field_simp
  nlinarith

#print axioms conductor_weight
#print axioms conductor_decay
#print axioms conductor_count
#print axioms conductor_window
#print axioms conductor_point
end B33
