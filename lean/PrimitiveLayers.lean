import Mathlib

namespace B33
open Finset

theorem pl_lcm {x d r : ℕ} (h : r ∣ Nat.lcm x d) :
    Nat.lcm x (Nat.lcm d r) = Nat.lcm x d := by
  apply Nat.dvd_antisymm
  · exact Nat.lcm_dvd (Nat.dvd_lcm_left _ _) (Nat.lcm_dvd (Nat.dvd_lcm_right _ _) h)
  · exact Nat.lcm_dvd (Nat.dvd_lcm_left _ _)
      ((Nat.dvd_lcm_left _ _).trans (Nat.dvd_lcm_right _ _))

theorem pl_density (x e H : ℕ) (h : Nat.gcd x e ≠ 0) :
    Nat.lcm (x / Nat.gcd x e) H * Nat.gcd x (e*H) = x * H := by
  have hd := Nat.gcd_dvd_left x e
  have hg := Nat.gcd_dvd_right x e
  have hc := Nat.coprime_div_gcd_div_gcd (Nat.pos_of_ne_zero h)
  have ht : Nat.gcd x (e*H) = Nat.gcd x e * Nat.gcd (x / Nat.gcd x e) H := by
    rw [← hc.symm.gcd_mul_left_cancel_right H, ← Nat.gcd_mul_left,
      Nat.mul_div_cancel' hd, ← mul_assoc, Nat.mul_div_cancel' hg]
  rw [ht, mul_left_comm, mul_comm (Nat.lcm _ _), Nat.gcd_mul_lcm, ← mul_assoc,
    Nat.mul_div_cancel' hd]

theorem pl_local (t : ℝ) (i j : ℕ) (hi : 0 < i) :
    (if j ≤ i then 1-t else 0) -
      (if j < i then (if i = 1 then 1 else 1-t) else 0) =
    if j = i then 1-t else if i = 1 ∧ j = 0 then -t else 0 := by
  split_ifs <;> first | omega | ring

theorem pl_mass {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) :
    |1| + |(-t)| = 1+t ∧ |1-t| ≤ 1+t := by
  rw [abs_neg, abs_of_nonneg ht, abs_one, abs_of_nonneg (sub_nonneg.mpr hu)]
  exact ⟨rfl, by linarith⟩

theorem pl_parity (a b d : ℝ) :
    (a+b-d)^2+(a-b-d)^2 = 2*((a-d)^2+b^2) := by ring

theorem pl_abs {α β : Type*} (s : Finset α) (t : Finset β)
    (c : α → β → ℝ) (a : β → ℝ) (C : ℝ)
    (h : ∀ j ∈ t, ∑ i ∈ s, |c i j| ≤ C) :
    ∑ i ∈ s, |∑ j ∈ t, c i j * a j| ≤ C * ∑ j ∈ t, |a j| := by
  calc
    _ ≤ ∑ i ∈ s, ∑ j ∈ t, |c i j * a j| := sum_le_sum fun _ _ => abs_sum_le_sum_abs _ _
    _ ≤ _ := by
      rw [sum_comm, mul_sum]
      simp only [abs_mul, ← sum_mul]
      exact sum_le_sum fun j hj => mul_le_mul_of_nonneg_right (h j hj) (abs_nonneg _)

end B33

#print axioms B33.pl_lcm
#print axioms B33.pl_density
#print axioms B33.pl_local
#print axioms B33.pl_mass
#print axioms B33.pl_parity
#print axioms B33.pl_abs
