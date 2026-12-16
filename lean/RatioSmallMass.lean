import Mathlib

namespace B33

open Finset

theorem mass_separate {l v a b : ℕ} (hl : l.Coprime v)
    (h : l*b = a*v) (ha : 0 < a) (hu : a < 2*l) (hp : 0 < l) :
    (a,b) = (l,v) := by
  have hd : l ∣ a := hl.dvd_of_dvd_mul_right (show l ∣ a*v from h ▸ (dvd_mul_right l b))
  obtain ⟨k,rfl⟩ := hd
  have h1 : k < 2 := by
    apply Nat.lt_of_mul_lt_mul_left (show l*k < l*2 by simpa [mul_comm] using hu)
  have hk : k = 1 := by
    by_contra hn
    have : k = 0 := by omega
    simp [this] at ha
  subst k
  simp only [mul_one] at *
  exact Prod.ext rfl (Nat.eq_of_mul_eq_mul_left hp h)

theorem mass_trim {ι : Type*} (s : Finset ι) (x : ι → ℝ) (z : ℝ)
    (hx : ∀ i ∈ s, z ≤ x i ^ 2) :
    z * ∑ i ∈ s, x i ^ 2 ≤ ∑ i ∈ s, x i ^ 4 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  calc
    _ ≤ x i ^ 2 * x i ^ 2 := by gcongr; exact hx i hi
    _ = _ := by ring

theorem mass_diagonal {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, x i ^ 2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) x

theorem mass_interpolate {x y z w : ℝ} (hy : 0 < y)
    (ha : y ^ 2 ≤ x * z) (hb : z ^ 2 ≤ y * w) :
    y ^ 3 ≤ x ^ 2 * w := by
  apply le_of_mul_le_mul_left _ hy
  calc
    _ = (y ^ 2) ^ 2 := by ring
    _ ≤ (x * z) ^ 2 := by gcongr
    _ = x ^ 2 * z ^ 2 := by ring
    _ ≤ x ^ 2 * (y * w) := by gcongr
    _ = _ := by ring

theorem mass_exponents :
    (107 : ℝ) - 2*27 + 2*9.61 < 80 ∧
    (8 : ℝ)*9.61-2*11 < 2*32 ∧
    (107 : ℝ)/2+40+32+2*11-(2*107-80) = 13.5 := by
  norm_num

#print axioms mass_separate
#print axioms mass_trim
#print axioms mass_diagonal
#print axioms mass_interpolate
#print axioms mass_exponents
end B33
