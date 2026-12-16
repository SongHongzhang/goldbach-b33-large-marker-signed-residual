import Mathlib

namespace B33
open Finset

theorem gj_local {p : ℝ} (hp : 2 < p) :
    (1-1/(p-1))*(p/(p-1)) = 1 - 1/(p-1)^2 ∧
    (1+1/(p*(p-2)))*(p/(p-1)^2) = 1/(p-2) := by
  have h₁ : p-1 ≠ 0 := by linarith
  have h₂ : p-2 ≠ 0 := by linarith
  have h₀ : p ≠ 0 := by linarith
  constructor <;> field_simp <;> ring

theorem gj_conv {p : ℝ} (hp : 2 < p) (x : ℝ) (hx : x ≠ p) :
    (1-x/p)*(1-x/((p-1)*(p-x))) = 1-x/(p-1) := by
  have h₁ : p-1 ≠ 0 := by linarith
  have h₂ : p-x ≠ 0 := sub_ne_zero.mpr hx.symm
  have h₀ : p ≠ 0 := by linarith
  field_simp
  ring

theorem gj_zero_deriv {z : ℝ → ℝ} {v : ℝ}
    (h : HasDerivAt z v 0) (d : ℝ) (hd : 0 < d) :
    HasDerivAt (fun x => z x * Real.log ((1/16-x)/d))
      (v * Real.log ((1/16)/d) - 16 * z 0) 0 := by
  have h₁ := ((hasDerivAt_id' (0:ℝ)).const_sub (1/16)).div_const d
  have h₂ := h₁.log (by dsimp; positivity)
  convert h.mul h₂ using 1
  simp only [sub_zero]
  field_simp
  ring

theorem gj_transfer {ι : Type*} (I : Finset ι) (w f : ι → ℝ) (b : ℝ) :
    |(∑ i ∈ I, w i * f i) - (∑ i ∈ I, w i)*b| ≤
      ∑ i ∈ I, |w i| * |f i - b| := by
  rw [sum_mul, ← sum_sub_distrib]
  simp_rw [← mul_sub, ← abs_mul]
  exact abs_sum_le_sum_abs _ _

theorem gj_share {p c : ℝ} (hp : 0 < p) (hc : 0 < c) :
    0 < p/(p+c) ∧ p/(p+c) < 1 ∧
    p/(p+c)*c - (1-p/(p+c))*p = 0 := by
  refine ⟨by positivity, (div_lt_one (by positivity)).mpr (by linarith), ?_⟩
  field_simp
  ring

theorem gj_center (x y v w z : ℝ) :
    z*x-(1-z)*y = (x-v) + z*v - (1-z)*w + (z-1)*(x+y-v-w) := by
  ring

theorem gj_scale {S N L c : ℝ} (hc : c ≠ 0) (hl : L ≠ 0) :
    N*L*c*(S/c)/L=N*S := by
  field_simp

end B33

#print axioms B33.gj_local
#print axioms B33.gj_conv
#print axioms B33.gj_zero_deriv
#print axioms B33.gj_transfer
#print axioms B33.gj_share
#print axioms B33.gj_center
#print axioms B33.gj_scale
