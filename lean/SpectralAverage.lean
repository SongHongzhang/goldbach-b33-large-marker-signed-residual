import Mathlib

namespace B33
open Finset

/-- Weighted Hölder with exponents 4,4,2 in fourth-power form. -/
theorem spectral_holder {ι : Type*} (s : Finset ι) (w x y z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i * x i * y i * z i)^4 ≤
    (∑ i ∈ s, w i * (x i)^4) * (∑ i ∈ s, w i * (y i)^4) *
      (∑ i ∈ s, w i * (z i)^2)^2 := by
  have cs : ∀ f g : ι → ℝ, (∑ i ∈ s, w i * f i * g i)^2 ≤
      (∑ i ∈ s, w i * (f i)^2) * (∑ i ∈ s, w i * (g i)^2) := by
    intro f g
    have h : ∀ a b : ι → ℝ, (∑ i ∈ s, w i * a i * b i) =
        ∑ i ∈ s, (Real.sqrt (w i)*a i)*(Real.sqrt (w i)*b i) := by
      intro a b
      apply sum_congr rfl
      intro i hi
      rw [mul_mul_mul_comm (Real.sqrt (w i)) (a i), ← sq, Real.sq_sqrt (hw i hi), mul_assoc]
    have h' : ∀ a : ι → ℝ, (∑ i ∈ s, w i * (a i)^2) =
        ∑ i ∈ s, (Real.sqrt (w i)*a i)^2 := by
      intro a
      apply sum_congr rfl
      intro i hi
      rw [mul_pow, Real.sq_sqrt (hw i hi)]
    rw [h, h', h']
    exact sum_mul_sq_le_sq_mul_sq s _ _
  have a := cs (fun i => x i * y i) z
  simp only [← mul_assoc, mul_pow] at a
  have b := cs (fun i => x i ^ 2) (fun i => y i ^ 2)
  simp only [← pow_mul] at b
  rw [show (4 : ℕ) = 2*2 by decide, pow_mul]
  refine le_trans (pow_le_pow_left₀ (sq_nonneg _) a 2) ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_right b (sq_nonneg _)

/-- A repeated Hecke index preserves the length up to a divisor factor. -/
theorem hecke_product_length {u v g B : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hu' : g*u ≤ B) (hv' : g*v ≤ B) (hg : 1 ≤ g) :
    g^2 * (u*v) ≤ B^2 ∧ u*v ≤ B^2 := by
  have a : g^2 * (u*v) ≤ B^2 := by
    rw [sq, sq, mul_mul_mul_comm]
    exact mul_le_mul hu' hv' (by nlinarith) (by nlinarith)
  exact ⟨a, (le_mul_of_one_le_left (mul_nonneg hu hv) (by nlinarith : 1 ≤ g^2)).trans a⟩

/-- Reinsert the divisor of the level after removing the fixed shift. -/
theorem old_index {e z b u ν e₀ e' z' : ℕ} (he : e = e₀*e') (hz : z = e₀*z')
    (hν : ν = e'*(b*u)) :
    z*ν = e*(z'*(b*u)) ∧ b*(e*u) = e₀*ν := by
  rw [he, hz, hν]
  constructor <;> ring

theorem scale_cusp (r s β δ : ℤ) (h : r*δ-s*β = 1) :
    let W : Matrix (Fin 2) (Fin 2) ℤ := !![r,β; r*s,r*δ]
    W.det = r := by
  dsimp
  rw [Matrix.det_fin_two]
  simp
  linear_combination r*h

theorem old_cusp {r s β δ l d e : ℚ} (hd : d ≠ 0) (he : e ≠ 0) (hl : l ≠ 0)
    (h : r*δ-s*β = 1) :
    let U : Matrix (Fin 2) (Fin 2) ℚ := !![d*l,e*β; s*l/e,r*δ/d]
    U.det = l ∧
    !![d*e,0; 0,1] * !![r,β; r*s,r*δ] =
      d • (U * !![e*r/(d*l),0; 0,1]) := by
  dsimp
  constructor
  · rw [Matrix.det_fin_two]
    simp
    field_simp
    linear_combination h
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
      field_simp

end B33

#print axioms B33.spectral_holder
#print axioms B33.hecke_product_length
#print axioms B33.old_index
#print axioms B33.scale_cusp
#print axioms B33.old_cusp
