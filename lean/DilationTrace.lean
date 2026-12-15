import Mathlib

namespace B33
open Finset

theorem dt_inverse {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (r : ι) (hr : r ∈ s) (A : ι → ℂ) (u v : ι → ι → ℂ)
    (h : ∀ j ∈ s, ∑ d ∈ s, u r d * v d j = if j = r then 1 else 0) :
    (∑ d ∈ s, u r d * (∑ j ∈ s, v d j * A j)) = A r := by
  simp only [mul_sum, ← mul_assoc]
  rw [sum_comm]
  simp only [← sum_mul]
  calc
    _ = ∑ j ∈ s, (if j = r then (1 : ℂ) else 0) * A j :=
      sum_congr rfl fun j hj => by rw [h j hj]
    _ = A r := by simp [ite_mul, hr]

theorem dt_scale {r a x : ℕ} (hr : 0 < r) :
    r ∣ a*x ↔ r / Nat.gcd r a ∣ x := by
  have hg := Nat.gcd_pos_of_pos_left a hr
  have hc := Nat.coprime_div_gcd_div_gcd hg
  rw [← hc.dvd_mul_left]
  symm
  rw [← Nat.mul_dvd_mul_iff_left hg, ← mul_assoc,
      Nat.mul_div_cancel' (Nat.gcd_dvd_left r a), Nat.mul_div_cancel' (Nat.gcd_dvd_right r a)]

theorem dt_moment {s : Finset ℕ} (a b : ℕ → ℕ) (h : ∏ i ∈ s, a i = ∏ i ∈ s, b i) :
    (∏ i ∈ s, a i * b i) = (∏ i ∈ s, a i)^2 ∧
    (∏ i ∈ s, a i) ≤ ∏ i ∈ s, max (a i) (b i) := by
  constructor
  · rw [prod_mul_distrib, ← h, sq]
  · exact prod_le_prod (fun i _ => le_max_left _ _)

theorem dt_cycle {ι : Type*} [Fintype ι] (t : ι → ℚ) (p : Equiv.Perm ι)
    (h : ∀ i, t i ≠ 0) : (∏ i, t i / t (p i)) = 1 := by
  rw [prod_div_distrib, Equiv.prod_comp p t]
  exact div_self (prod_ne_zero_iff.mpr (fun i _ => h i))

theorem dt_lift {a b m t : ℕ} (hb : 0 < b)
    (hm : a*m = b*t) (hc : Nat.Coprime a b) :
    ∃ v, m = b*v ∧ t = a*v := by
  obtain ⟨v, hv⟩ := hc.symm.dvd_mul_left.mp (show b ∣ a*m by rw [hm]; simp)
  refine ⟨v, hv, ?_⟩
  apply Nat.eq_of_mul_eq_mul_left hb
  rw [← hm, hv, mul_left_comm]

theorem dt_loss {s : Finset ℕ} (f : ℕ → ℝ) :
    ∑ i ∈ s, ∑ j ∈ s, |f i| * |f j| ≤ (s.card : ℝ) * ∑ i ∈ s, (f i)^2 := by
  calc
    _ ≤ ∑ i ∈ s, ∑ j ∈ s, ((f i)^2/2 + (f j)^2/2) := by
      refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
      nlinarith [sq_nonneg (|f i| - |f j|), sq_abs (f i), sq_abs (f j)]
    _ = _ := by
      simp only [sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_sum, ← sum_div]
      ring

end B33

#print axioms B33.dt_inverse
#print axioms B33.dt_scale
#print axioms B33.dt_moment
#print axioms B33.dt_cycle
#print axioms B33.dt_lift
#print axioms B33.dt_loss
