import Mathlib

namespace B33

open Finset

theorem product_recover {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (a : κ → ℂ) (w : ι → κ → ℂ)
    (hw : ∀ j ∈ t, ∑ i ∈ s, w i j = (s.card : ℂ)) :
    ∑ i ∈ s, ∑ j ∈ t, w i j * a j = s.card * ∑ j ∈ t, a j := by
  rw [sum_comm, mul_sum]
  apply sum_congr rfl
  intro j hj
  rw [← sum_mul, hw j hj]

theorem product_jensen {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℂ) (z : ℂ) (h : ∑ i ∈ s, f i = s.card * z) :
    s.card * ‖z‖^2 ≤ ∑ i ∈ s, ‖f i‖^2 := by
  have hc : 0 < (s.card : ℝ) := by exact_mod_cast card_pos.mpr hs
  have h1 := norm_sum_le s f
  rw [h, norm_mul, Complex.norm_natCast] at h1
  have h2 := sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) (fun i => ‖f i‖)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at h2
  apply le_of_mul_le_mul_left _ hc
  calc
    _ = ((s.card : ℝ) * ‖z‖)^2 := by ring
    _ ≤ _ := (pow_le_pow_left₀ (by positivity) h1 2).trans h2

theorem product_twist {F : Type*} [Field F] {p : F}
    (hp : p ≠ 0) (b y l h : F) :
    (b/p)*l*(p*y) = b*l*y ∧ h*(p*y) = (p*h)*y := by
  constructor
  · field_simp
  · ring

theorem product_gap {j q m n : ℝ}
    (hj : |j-11| ≤ 0.002) (hq : |q-85| ≤ 0.002)
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002) :
    j+q+n-(2*q+4*j-m) ≤ -5.98 ∧
    j+2*n+(q+j)/2-(2*q+4*j-m) ≤ -10.97 ∧
    2*j+2*n+q/2+j-(2*q+4*j-m) ≤ 5.52 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

theorem product_support (p l t g : ℝ) (hp : 0 < p) (hl : 0 < l)
    (ht : 0 < t) (hg : 0 < g) :
    ((p*l/g)/(t*l/g)) = p/t := by
  field_simp

theorem product_window {j q m n t : ℝ}
    (hj : |j-11| ≤ 0.002) (hq : |q-85| ≤ 0.002)
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002) (ht : t ≤ 10.9) :
    j+m+t+n-(2*q+4*j-m) ≤ -0.08 ∧
    5.09 ≤ q+j-m-t ∧
    16.09 ≤ q+2*j-m-t := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms product_window
#print axioms product_recover
#print axioms product_jensen
#print axioms product_twist
#print axioms product_gap
#print axioms product_support
end B33
