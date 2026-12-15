import Mathlib

namespace B33

open Finset

theorem sm_square {ι : Type*} (s : Finset ι) (w y u : ι → ℝ)
    (h : ∀ i ∈ s, 0 ≤ w i) (hw : ∑ i ∈ s, w i * u i ^ 2 ≠ 0)
    (hy : ∑ i ∈ s, w i * y i * u i = 1) :
    (∑ i ∈ s, w i * u i ^ 2)⁻¹ ≤ ∑ i ∈ s, w i * y i ^ 2 := by
  let c := (∑ i ∈ s, w i * u i ^ 2)⁻¹
  have pos : 0 ≤ ∑ i ∈ s, w i * (y i - c*u i)^2 :=
    sum_nonneg fun i hi => mul_nonneg (h i hi) (sq_nonneg _)
  have e : (∑ i ∈ s, w i * (y i - c*u i)^2) =
      (∑ i ∈ s, w i * y i^2) - 2*c*(∑ i ∈ s, w i*y i*u i) +
      c^2*(∑ i ∈ s, w i * u i^2) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl (fun i _ => by ring)
  rw [e,hy] at pos
  have hc : c * (∑ i ∈ s, w i * u i^2) = 1 := inv_mul_cancel₀ hw
  rw [pow_two c, mul_assoc c c, hc] at pos
  change c ≤ _
  linarith

theorem sm_lcm {a b r : ℕ} (ha : a ≤ r) (hb : b ≤ r)
    (h0 : 0 < a) (h1 : 0 < b) :
    Nat.lcm a b ≤ r^2 := by
  rw [pow_two]
  exact (Nat.le_of_dvd (Nat.mul_pos h0 h1) (Nat.lcm_dvd (dvd_mul_right a b) (dvd_mul_left b a))).trans (Nat.mul_le_mul ha hb)

theorem sm_sign (x : ℝ) : 0 ≤ x^2 := sq_nonneg _

theorem sm_visible {r s : ℝ} (hr : 0.0449 < r) (hr' : r < 0.0461)
    (hs : 0.0509 < s) (hs' : s < 0.0521) :
    r < 0.0625 ∧ s < 0.0625 ∧ 0.0625 < r+s ∧ r+s < 0.0982 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem sm_window {p q : ℝ} (hp : 0.5383 < p) (hp' : p < 0.5402)
    (hq : 0.5298 < q) (hq' : q < 0.5322) :
    0.507 < q ∧ q < p ∧ p+q ≤ 1.0855 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sm_isolate {m a b c : ℝ} (hm : 0.5383 < m)
    (ha : 0.2629 < a) (ha' : a < 0.2761) (hb : 0.0449 < b)
    (hc : c < 0.0982) :
    0.5785 < m+b ∧ a+c < 0.507 ∧ 0.5785 < a+0.361 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sm_single {a t : ℝ} (ha : 0.2609 < a)
    (ht : 0.459 < t) (ht' : t < 0.471) :
    t < 0.507 ∧ 0.5785 < a+t := by constructor <;> linarith

theorem sm_mass {a : ℝ} (ha : 0.507 < a) :
    7 < a/0.062475 - 1 := by
  rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num : (0:ℝ) < 0.062475)]
  linarith

end B33

#print axioms B33.sm_square
#print axioms B33.sm_lcm
#print axioms B33.sm_sign
#print axioms B33.sm_visible
#print axioms B33.sm_window
#print axioms B33.sm_isolate
#print axioms B33.sm_single
#print axioms B33.sm_mass
