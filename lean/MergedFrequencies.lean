import Mathlib

namespace B33
open Finset

theorem mf_common {z b n t : ℕ} (h : b ∣ n-z*t) (h' : z*t ≤ n) :
    Nat.gcd z b ∣ n := by
  have hd := dvd_trans (Nat.gcd_dvd_right z b) h
  have hz := dvd_mul_of_dvd_left (Nat.gcd_dvd_left z b) t
  simpa only [Nat.sub_add_cancel h'] using dvd_add hd hz

theorem mf_injective {Z b c k l : ℤ} (h : IsCoprime Z (b*c)) :
    b*c ∣ Z*(k*c-l*b) ↔ b*c ∣ k*c-l*b := by
  constructor
  · intro hd
    obtain ⟨x,y,he⟩ := h
    have h₁ := dvd_mul_of_dvd_right hd x
    have h₂ : b*c ∣ y*(b*c)*(k*c-l*b) := dvd_mul_of_dvd_left (dvd_mul_left _ _) _
    convert dvd_add h₁ h₂ using 1
    linear_combination -(k*c-l*b)*he
  · exact fun hd => dvd_mul_of_dvd_right hd _

theorem mf_phase {b c k l n j : ℝ} (hb : b ≠ 0) (hc : c ≠ 0)
    (h : k*c-l*b = b*c*j) : -n*k/b - -n*l/c = -n*j := by
  field_simp
  linear_combination -n*h

theorem mf_fiber {b c u v k l d : ℤ} (hb : b = d*u) (hc : c = d*v) :
    k*c-l*b = d*(k*v-l*u) := by rw [hb,hc]; ring

theorem mf_linear {ι : Type*} (I : Finset ι) (a f : ι → ℂ) (b c : ℂ) :
    (∑ i ∈ I, a i * (f i - b*c)) =
      (∑ i ∈ I, a i * f i) - (∑ i ∈ I, a i)*b*c := by
  simp only [mul_sub, sum_sub_distrib, sum_mul, mul_assoc]

theorem mf_jump {ι : Type*} (I : Finset ι) (a : ι → ℂ) (C : ℝ)
    (h : ∀ i ∈ I, ‖a i‖ ≤ C) :
    ‖∑ i ∈ I, a i‖ ≤ I.card * C := by
  exact (norm_sum_le _ _).trans (by simpa using sum_le_sum h)

theorem mf_points {g b c d L : ℝ} (hb : 0 < b) (hc : 0 < c)
    (h : L*g = b*c) :
    g*(1+2*d*L)/(b*c) = g/(b*c)+2*d := by
  field_simp
  linear_combination 2*d*h

theorem mf_weight {u v g : ℝ} (hg : 0 ≤ g) :
    g*|u*v| ≤ g*(u^2+v^2)/2 := by
  rw [abs_mul]
  have h : |u| * |v| ≤ (u^2+v^2)/2 := by
    nlinarith [sq_nonneg (|u|-|v|),sq_abs u,sq_abs v]
  convert mul_le_mul_of_nonneg_left h hg using 1
  ring

end B33
#print axioms B33.mf_common
#print axioms B33.mf_injective
#print axioms B33.mf_phase
#print axioms B33.mf_fiber
#print axioms B33.mf_linear
#print axioms B33.mf_jump
#print axioms B33.mf_points
#print axioms B33.mf_weight
