import Mathlib

namespace B33
open Finset

theorem ml_span {α V : ℝ} (hp : 0.56955 < α ∧ α < 0.5785)
    (hv : 0.0582357 < V ∧ V ≤ 1/16) :
    10*0.0355+0.003 < 1-α-V ∧ 1-α-V < 11*0.0355-0.01 := by
  constructor <;> linarith

theorem ml_edges {d e G r J η : ℝ} (he : 0 ≤ e) :
    ((0.1381+d+e+J/3+η < r ∧ r < 0.14805-G-max d e) ↔
      (0.1381+d+J/3+η < r ∧ r < 0.14805-G-d) ∧
       e < min (r-0.1381-d-J/3-η) (0.14805-G-r)) ∧
    ((0.2006+max d e+J/3+η < r ∧ r < 0.21055-G-d-e) ↔
      (0.2006+d+J/3+η < r ∧ r < 0.21055-G-d) ∧
       e < min (r-0.2006-J/3-η) (0.21055-G-d-r)) := by
  simp only [lt_min_iff]
  rcases le_total d e with h|h
  · rw [max_eq_right h]; constructor <;> constructor <;> intro H <;>
      repeat' first | constructor | linarith
  · rw [max_eq_left h]; constructor <;> constructor <;> intro H <;>
      repeat' first | constructor | linarith

theorem ml_step {ι : Type*} (S : Finset ι) (b : ι → ℝ)
    (F : ℝ → ℝ) (x h : ℝ) :
    (∑ i ∈ S, (F (x+b i) - F (x+h+b i))) =
      (∑ i ∈ S, F (x+b i)) - ∑ i ∈ S, F (x+h+b i) := by
  rw [sum_sub_distrib]

theorem ml_three (a b c d e f g h : ℝ) :
    ((a-b)-(c-d))-((e-f)-(g-h)) =
      ((a-e)-(b-f))-((c-g)-(d-h)) := by ring

theorem ml_interval {ι : Type*} (S : Finset ι) (x w : ι → ℝ)
    (r t h M : ℝ)
    (bound : ∀ v : ℝ, (∑ i ∈ S, if v-h ≤ x i ∧ x i ≤ v then w i else 0) ≤ M) :
    (∑ i ∈ S, if r ≤ x i + t ∧ x i + t ≤ r+h then w i else 0) ≤ M := by
  convert bound (r+h-t) using 1
  apply sum_congr rfl
  intro i _
  have H : (r ≤ x i + t ∧ x i + t ≤ r+h) ↔
      (r+h-t-h ≤ x i ∧ x i ≤ r+h-t) := by constructor <;> intro hx <;> constructor <;> linarith
  simp only [H]

theorem ml_moment {ι κ : Type*} (S : Finset ι) (T : Finset κ)
    (w : ι → ℝ) (b : κ → ℝ) (K : ι → κ → ℝ) (M : ℝ)
    (hb : ∀ j ∈ T, 0 ≤ b j)
    (h : ∀ j ∈ T, (∑ i ∈ S, w i * K i j) ≤ M) :
    (∑ i ∈ S, w i * ∑ j ∈ T, b j * K i j) ≤ M * ∑ j ∈ T, b j := by
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_le_sum
  intro j hj
  simpa only [sum_mul, mul_sum, mul_assoc, mul_comm, mul_left_comm] using
    mul_le_mul_of_nonneg_right (h j hj) (hb j hj)

theorem ml_scale {l : ℝ} (hl : 1 ≤ l) :
    l^3 * (l/l^6 + l^3/l^9) ≤ 2/l^2 := by
  have hp : 0 < l := by linarith
  field_simp
  linarith

theorem ml_mix {H D f g r t : ℝ} (hf : |f| ≤ r) (hg : |g| ≤ t) :
    |(H+f)-(D+g)-(H-D)| ≤ r+t := by
  rw [show (H+f)-(D+g)-(H-D) = f-g by ring]
  exact (abs_sub _ _).trans (add_le_add hf hg)

end B33

#print axioms B33.ml_span
#print axioms B33.ml_edges
#print axioms B33.ml_step
#print axioms B33.ml_three
#print axioms B33.ml_interval
#print axioms B33.ml_moment
#print axioms B33.ml_scale
#print axioms B33.ml_mix
