import Mathlib

namespace B33
open Finset

theorem modulus_dual {ι : Type*} (s : Finset ι) (D : ι → ℂ) (B : ℝ)
    (h : ∀ b : ι → ℂ, (∀ i, ‖b i‖ ≤ 1) → ‖∑ i ∈ s, b i * D i‖ ≤ B) :
    ∑ i ∈ s, ‖D i‖ ≤ B := by
  let b := fun i => (‖D i‖ : ℂ) / D i
  have hb : ∀ i, ‖b i‖ ≤ 1 := by
    intro i
    by_cases hi : D i = 0
    · simp [b, hi]
    · simp [b, div_self (norm_ne_zero_iff.mpr hi)]
  have he : ∀ i, b i * D i = (‖D i‖ : ℂ) := by
    intro i
    by_cases hi : D i = 0
    · simp [b, hi]
    · exact div_mul_cancel₀ _ hi
  have hh := h b hb
  simp_rw [he] at hh
  rw [← Complex.ofReal_sum, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (sum_nonneg (fun _ _ => norm_nonneg _))] at hh
  exact hh

theorem divisor_strip {s d h : ℕ} (hs : 0 < s) :
    s*d ∣ s*h ↔ d ∣ h := Nat.mul_dvd_mul_iff_left hs

theorem right_compatibility {g t t' m z : ℕ} (hz : g.Coprime z)
    (ht : m*t ≡ z [MOD g]) (hu : m*t' ≡ z [MOD g]) :
    t ≡ t' [MOD g] := by
  have h : z*t ≡ z*t' [MOD g] := by
    calc
      z*t ≡ m*t'*t [MOD g] := hu.symm.mul_right _
      _ = m*t*t' := by ring
      _ ≡ z*t' [MOD g] := ht.mul_right _
  exact Nat.ModEq.cancel_left_of_coprime hz h

theorem right_phase_bridge {t t' g y l b k : ℤ}
    (h : t'*l = 1 + g*y*b) (e : t = t' + g*k) :
    t*l = 1 + g*(y*b+k*l) ∧ t'*(y*b+k*l) = k + y*t*b := by
  subst t
  constructor
  · linear_combination h
  · linear_combination k*h

theorem centered_four {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) (u : ℝ) :
    u/(x*y) - (u/x)/y - (u/y)/x + u/(x*y) = 0 := by
  field_simp
  ring

#print axioms modulus_dual
#print axioms divisor_strip
#print axioms right_compatibility
#print axioms right_phase_bridge
#print axioms centered_four
end B33
