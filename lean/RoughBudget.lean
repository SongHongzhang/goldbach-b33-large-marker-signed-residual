import Mathlib
namespace B33

theorem absorbed_gcd {a u v y q n : ℕ} (he : a*(u*v)+y*q=n) :
    Nat.gcd a (Nat.gcd n y) = Nat.gcd a y := by
  apply Nat.dvd_antisymm
  · exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) ((Nat.gcd_dvd_right _ _).trans
      (Nat.gcd_dvd_right _ _))
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    refine Nat.dvd_gcd ?_ (Nat.gcd_dvd_right _ _)
    rw [← he]
    exact dvd_add (dvd_mul_of_dvd_left (Nat.gcd_dvd_left _ _) _)
      (dvd_mul_of_dvd_left (Nat.gcd_dvd_right _ _) _)

theorem remaining_gcd {a g u v : ℕ} (ha : 0 < a) (h : g ∣ a*(u*v)) :
    g / Nat.gcd a g ∣ u*v := by
  have hp : 0 < Nat.gcd a g := Nat.gcd_pos_of_pos_left _ ha
  have hc := Nat.coprime_div_gcd_div_gcd hp
  apply hc.symm.dvd_of_dvd_mul_left
  apply Nat.dvd_of_mul_dvd_mul_left hp
  rw [Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _), ← mul_assoc,
    Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)]
  exact h

theorem reduced_rectangle {A h d e i j y q n : ℕ} (hp : 0 < h*(d*e))
    (he : (h*A)*(d*i*(e*j)) + h*(d*e)*y*q = h*(d*e)*n) : A*(i*j)+y*q=n := by
  apply Nat.eq_of_mul_eq_mul_left hp
  convert he using 1
  ring

theorem support_balance {z w : ℝ} (h : w = z * Real.log z) :
    1-w+z = 2-(1-z+z*Real.log z) := by rw [h]; ring

theorem smooth_log : Real.log (4 / 0.0015) < 8 := by
  apply (Real.log_lt_iff_lt_exp (by norm_num : (0 : ℝ) < 4 / 0.0015)).mpr
  calc
    _ < (2.7 : ℝ)^8 := by norm_num
    _ ≤ (Real.exp 1)^8 := by
      gcongr
      linarith [Real.exp_one_gt_d9]
    _ = Real.exp 8 := by rw [← Real.exp_nat_mul]; norm_num

theorem smooth_budget {e : ℝ} (he : 0.043 < e) :
    (2-e)*0.015+0.0015*(1+8) < e ∧
    (2-e)*0.005+0.004*(1+7) < e ∧
    (4:ℝ)*0.022+2*0.006*(2+5)+0.03 < 1 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

#print axioms absorbed_gcd
#print axioms remaining_gcd
#print axioms reduced_rectangle
#print axioms support_balance
#print axioms smooth_log
#print axioms smooth_budget
end B33
