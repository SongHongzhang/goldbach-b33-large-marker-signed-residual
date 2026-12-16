import Mathlib

namespace B33
open Finset

theorem ps_product {t k a u l b : ℕ} (h : t*k*b = u*l*a) :
    t ∣ u*l*a ∧ k ∣ u*l*a ∧ b ∣ u*l*a := by
  rw [← h]
  exact ⟨dvd_mul_of_dvd_left (dvd_mul_right _ _) _,
    dvd_mul_of_dvd_left (dvd_mul_left _ _) _, dvd_mul_left _ _⟩

theorem ps_cross (z₁ z₂ k₁ k₂ a₁ a₂ c : ℤ) :
    z₁*k₁*(c*a₂)-z₂*k₂*(c*a₁) = c*(z₁*k₁*a₂-z₂*k₂*a₁) := by ring

theorem ps_loss {t m R V : ℝ} (ht : 0 < t) (hm : 0 < m)
    (hr : 0 < R) (hv : 0 < V) (h : t ≤ R) (g : m ≤ V) :
    (t/R) * (m/V) * (R*V/(t*m)) = 1 ∧ (t/R)*(m/V) ≤ 1 := by
  constructor
  · field_simp
  · rw [div_mul_div_comm, div_le_one (by positivity)]
    exact mul_le_mul h g hm.le hr.le

theorem ps_scale {P A W N c : ℝ} (hp : 0 < P) (ha : 0 < A)
    (hw : 0 < W) (hn : 0 < N) (hc : 0 < c) :
    let r := A^2/c
    let H := P*A*W/N
    let M := W/P
    let R := N*H*A/c
    M*R = W^2*r ∧ (r*M)/W^2 = A^2/(P*W*c) ∧ M/r = W/(P*A)*(c/A) := by
  dsimp only
  constructor
  · field_simp
  constructor <;> field_simp

theorem ps_budget {x y u : ℝ} (hx : x ≤ 0.573975) (hy : y ≤ 0.573975)
    (hu : u ≤ 0.0625) (hq : x-u ≤ 0.511475) :
    let h := x+y-1
    h-u ≤ 0.08545 ∧ 2*h-y ≤ -0.278075 ∧
    2*h+u-(x+y-u)/2 + max 0 (y-x)/2 + 7/64*(1+h+u) ≤ -0.05193203125 := by
  dsimp only
  refine ⟨by linarith, by linarith, ?_⟩
  rcases max_choice (0:ℝ) (y-x) with e | e <;> rw [e] <;> linarith

theorem ps_obstruction :
    (2*(2*0.573975-1) + 0.125 - (2*0.573975-0.125)/2 +
     7/64*(2*0.573975+0.125) : ℝ) = 0.04865390625 := by norm_num

theorem ps_row {ι : Type*} [DecidableEq ι] (I : Finset ι)
    (T : ι → ι → ℝ) {D E : ℝ}
    (hd : ∀ i ∈ I, T i i ≤ D)
    (he : ∀ i ∈ I, ∑ j ∈ I.erase i, T i j ≤ E) :
    ∑ i ∈ I, ∑ j ∈ I, T i j ≤ (I.card : ℝ)*(D+E) := by
  rw [← nsmul_eq_mul, ← sum_const]
  refine sum_le_sum fun i hi => ?_
  rw [← add_sum_erase I (T i) hi]
  exact add_le_add (hd i hi) (he i hi)

end B33
#print axioms B33.ps_product
#print axioms B33.ps_cross
#print axioms B33.ps_loss
#print axioms B33.ps_scale
#print axioms B33.ps_budget
#print axioms B33.ps_obstruction
#print axioms B33.ps_row
