import Mathlib

namespace B33

open Finset

theorem four_disjoint {l v j k : ℕ} (hl : l.Coprime j)
    (hv : v.Coprime k)
    (h : l*k^3 = v*j^3) : j = k := by
  have hd : j^3 ∣ k^3 := (hl.pow_right 3).symm.dvd_of_dvd_mul_left
    (show j^3 ∣ l*k^3 by rw [h]; exact dvd_mul_left _ _)
  have he : k^3 ∣ j^3 := (hv.pow_right 3).symm.dvd_of_dvd_mul_left
    (show k^3 ∣ v*j^3 by rw [← h]; exact dvd_mul_left _ _)
  have hf := Nat.dvd_antisymm hd he
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (ne_of_lt (by gcongr : j^3 < k^3)) hf
  · exact (ne_of_lt (by gcongr : k^3 < j^3)) hf.symm

theorem four_projector {p : ℝ} (hp : 2 ≤ p) :
    p / (p-1) * (1 - 1/(p-1)) = 1 - 1/(p-1)^2 := by
  have h : p-1 ≠ 0 := by linarith
  field_simp
  ring

theorem four_upper {ι : Type*} (s : Finset ι) (a w : ι → ℝ)
    {z : ℝ} (hw : ∀ i ∈ s, 1 ≤ z*w i ^ 2) :
    (∑ i ∈ s, a i*w i)^2 ≤ (∑ i ∈ s, a i ^ 2) * (z^7 * ∑ i ∈ s, w i ^ 16) := by
  apply (sum_mul_sq_le_sq_mul_sq s a w).trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  calc
    _ = 1 ^ 7 * w i ^ 2 := by ring
    _ ≤ (z * w i ^ 2)^7 * w i ^ 2 := by gcongr; exact hw i hi
    _ = _ := by ring

theorem four_bounds {m n q j g e : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (hg : 0 ≤ g) (hg' : g ≤ 1/8) (he : 0 ≤ e) (he' : e ≤ g) :
    let f := q+2*j-g-e
    let r := q+2*j-g
    let y := 2*(q+2*j)-m
    2*n-2*j+2*g-q/2 ≤ -0.23 ∧
    2*f-8*(f-m) ≤ -0.4 ∧
    (f+r+e)/2+n+7*11.38-q-y ≤ -0.32 ∧
    r+f+n-27.1-q-y ≤ -0.09 := by
  simp only [abs_le] at *
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

#print axioms four_disjoint
#print axioms four_projector
#print axioms four_upper
#print axioms four_bounds
end B33
