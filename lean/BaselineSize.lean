import Mathlib

namespace B33
open Finset

theorem bs_unit {n m b : ℕ} (hm : m ≤ n) (h : b ∣ n - m) (hc : m.Coprime b) :
    n.Coprime b := by
  obtain ⟨k,hk⟩ := h
  rw [← Nat.sub_add_cancel hm,hk,add_comm]
  simpa [Nat.Coprime, mul_comm] using hc

theorem bs_scale {z u : ℝ} (hz : 0.2631 < z) (hu : u ≤ 0.00995) :
    u + z/2 < z - 0.12 := by linarith

theorem bs_local {p : ℝ} (hp : 1 < p) :
    (1 + 1/(p-1))*(1-1/p) = 1 ∧
    (1 - 1/(p-1))/(1-1/p) = 1 - 1/(p-1)^2 := by
  have h : p ≠ 0 := by linarith
  have g : p-1 ≠ 0 := by linarith
  have k : 1-1/p ≠ 0 := by
    rw [sub_ne_zero]
    exact ((div_lt_iff₀ (by linarith : 0 < p)).mpr (by linarith : (1 : ℝ) < 1*p)).ne'
  constructor <;> field_simp <;> ring

theorem bs_sign {ι : Type*} (s : Finset ι) (μ w : ι → ℝ)
    (h : ∀ i ∈ s, μ i = -1 ∨ μ i = 0 ∨ μ i = 1) (e : ℝ) (he : e = -1 ∨ e = 1) :
    2 * (∑ i ∈ s, if μ i = e then w i else 0) =
    (∑ i ∈ s, μ i ^ 2 * w i) + e * ∑ i ∈ s, μ i * w i := by
  rw [mul_sum,mul_sum,← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  rcases he with rfl|rfl <;> rcases h i hi with h'|h'|h' <;> norm_num [h'] <;> ring

theorem bs_box {a y s d e B : ℝ}
    (ha : |a - 0.574| < 0.0001) (hy : |y - 0.510| < 0.0001)
    (hs : |s - 0.143| < 0.0001) (hd : |d - 0.001| < 0.0001)
    (he : |e - 0.001| < 0.0001) (hb : 0 ≤ B ∧ B ≤ 0.0005) :
    let G := 1.0855-a-y
    0 < G ∧ 0.06255 < a-y ∧ B < e ∧
    0.1381+d+e+(G+d+e-B)/3 < s ∧ s < 0.14805-G-max d e := by
  dsimp
  rw [abs_lt] at ha hy hs hd he
  rcases le_total d e with h|h
  · rw [max_eq_right h]
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h]
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bs_dominate {A B M N E : ℝ} (hb : 0 ≤ B) (h : |A+B-(M+N)| ≤ E) :
    A ≤ M+N+E := by linarith [(abs_le.mp h).2]

end B33

#print axioms B33.bs_unit
#print axioms B33.bs_scale
#print axioms B33.bs_local
#print axioms B33.bs_sign
#print axioms B33.bs_box
#print axioms B33.bs_dominate
