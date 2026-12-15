import Mathlib

namespace B33

open Finset

theorem sb_lower {a j w : ℝ} (ha : a ≤ 0.004975) (hj : j ≤ 0.000005)
    (hw : w ≤ 0.05752) : a+j+w ≤ 1/16 ∧ w < 0.057525 := by
  constructor <;> linarith

theorem sb_extend {α ρ D I η : ℝ}
    (hg : 0.06255 ≤ α-ρ) (h : α+ρ ≤ 1.0855)
    (hd : 0.0582357 < D ∧ D ≤ 1/16) (hi : I ≤ 1/16+η) :
    α+D+ρ+I-1 ≤ 0.2105+η ∧ 0.05823-η < α+D-ρ-I ∧
    0.00005-η ≤ α-ρ-I := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem sb_parts (w P C : ℝ) :
    max w 0*C + max (-w) 0*P =
      w*C + max (-w) 0*(P+C) := by
  rcases le_total w 0 with h|h
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h)]
    ring
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h)]
    ring

theorem sb_major (w P C : ℝ) (hp : 0 ≤ P) (hc : 0 ≤ C) :
    0 ≤ max w 0*C + max (-w) 0*P ∧
    max w 0*C + max (-w) 0*P ≤ |w| * (P+C) := by
  have hm : max w 0 ≤ |w| := max_le (le_abs_self _) (abs_nonneg _)
  have hn : max (-w) 0 ≤ |w| := max_le (neg_le_abs _) (abs_nonneg _)
  constructor
  · exact add_nonneg (mul_nonneg (le_max_right _ _) hc) (mul_nonneg (le_max_right _ _) hp)
  · rw [mul_add, add_comm (|w| * P)]
    exact add_le_add (mul_le_mul_of_nonneg_right hm hc) (mul_le_mul_of_nonneg_right hn hp)

theorem sb_transport {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (f u : ι → ℝ) (v : κ → ℝ) (h : 0 < ∑ j ∈ t, v j) :
    (∑ j ∈ t, ((∑ i ∈ s, f i * u i) / (∑ k ∈ t, v k)) * v j)
    = ∑ i ∈ s, f i * u i := by
  rw [← Finset.mul_sum, div_mul_cancel₀ _ h.ne']

theorem sb_commute {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (f : ι → κ → ℝ) (c : κ → ℝ) (u : ι → ℝ) (v : ℝ) :
    (∑ j ∈ t, c j * ((∑ i ∈ s, f i j * u i)/v)) =
    (∑ i ∈ s, (∑ j ∈ t, c j * f i j) * u i)/v := by
  simp only [← mul_div_assoc, ← sum_div, mul_sum, sum_mul, mul_assoc]
  rw [sum_comm]

theorem sb_bound {U D X Y E : ℝ} (hU : U ≤ X)
    (hD : D ≤ Y) (hX : X ≤ E) (hY : |Y-X| ≤ E) :
    U ≤ E ∧ D ≤ 2*E := by
  exact ⟨hU.trans hX, by linarith [(abs_le.mp hY).2]⟩

end B33

#print axioms B33.sb_lower
#print axioms B33.sb_extend
#print axioms B33.sb_parts
#print axioms B33.sb_major
#print axioms B33.sb_transport
#print axioms B33.sb_commute
#print axioms B33.sb_bound
