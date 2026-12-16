import Mathlib

namespace B33
open Finset

theorem density_units {d a r : ℕ} :
    Nat.gcd (d*a) (d*r) = d * Nat.gcd a r := Nat.gcd_mul_left _ _ _

theorem density_congr {d a r p z : ℕ} (hd : 0 < d) :
    p * (d*a) ≡ d*z [MOD d*r] ↔ p*a ≡ z [MOD r] := by
  rw [mul_left_comm p, Nat.ModEq]
  simp only [Nat.mul_mod_mul_left]
  exact Nat.mul_right_inj hd.ne'

theorem gram_row {ι : Type*} (s : Finset ι) (K : ι → ι → ℝ)
    (a : ι → ℝ) (R : ℝ)
    (hs : ∀ i j, K i j = K j i) (hp : ∀ i j, 0 ≤ K i j)
    (hr : ∀ i ∈ s, ∑ j ∈ s, K i j ≤ R) :
    ∑ i ∈ s, ∑ j ∈ s, K i j * (a i * a j) ≤ R * ∑ i ∈ s, (a i)^2 := by
  have one : ∑ i ∈ s, ∑ j ∈ s, K i j * (a i)^2 ≤ R * ∑ i ∈ s, (a i)^2 := by
    rw [mul_sum]
    refine sum_le_sum fun i hi => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hr i hi) (sq_nonneg _)
  have two : ∑ i ∈ s, ∑ j ∈ s, K i j * (a j)^2 ≤ R * ∑ i ∈ s, (a i)^2 := by
    rw [sum_comm]
    simpa only [fun i j => hs j i] using one
  have h : ∑ i ∈ s, ∑ j ∈ s, K i j * (a i * a j) ≤
      ∑ i ∈ s, ∑ j ∈ s, (K i j * (a i)^2 + K i j * (a j)^2) / 2 := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    nlinarith [mul_nonneg (hp i j) (sq_nonneg (a i - a j))]
  apply h.trans
  simp_rw [← sum_div, sum_add_distrib]
  linarith

theorem gram_room {x y : ℝ} (hx : x ≤ 2/3) (hy : y ≤ 1/16) :
    4*(1/16 : ℝ) + 1/48 ≤ 1-x-y := by linarith

theorem conductor_gain {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    {F N : ℝ} (hf : 0 < F) (hc : (s.card : ℝ) ≤ 2*F)
    (h : ∑ i ∈ s, (a i)^2 ≤ N^2) :
    (∑ i ∈ s, a i)^2 / F^2 ≤ 2*N^2/F := by
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at hcs
  have aux := hcs.trans (mul_le_mul hc h (sum_nonneg fun i _ => sq_nonneg _) (by positivity))
  field_simp
  nlinarith

#print axioms conductor_gain
#print axioms density_units
#print axioms density_congr
#print axioms gram_row
#print axioms gram_room
end B33
