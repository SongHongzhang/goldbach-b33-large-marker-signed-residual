import Mathlib

namespace B33

theorem pb_cover {d e M G B : ℝ}
    (hd : 0 ≤ d) (hg : 0 ≤ G) (he : e ≤ M) (hb : B ≤ e)
    (hw : 3*M + 4*d + 3*e + 4*G < 0.02985) :
    B < 0.004975 ∧ 0.057525 < 1/16-e ∧ 1/16-e ≤ 1/16-B := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem pb_lower {B w : ℝ} (hb : B ≤ 0.004975)
    (hw : 0.05255 < w ∧ w ≤ 0.057525) :
    B+w ≤ 1/16 ∧ 0.05255 < w := by
  exact ⟨by linarith, hw.1⟩

theorem pb_gap :
    Real.log ((1/16 : ℝ)/0.057525) < Real.log (0.057525/0.05255) := by
  apply Real.log_lt_log (by norm_num)
  norm_num

theorem pb_mass {u v u₀ v₀ ε : ℝ} (hu : u ≤ u₀ + ε) (hv : v₀ - ε ≤ v)
    (h : 2 * ε < v₀ - u₀) (hp : 0 ≤ u) :
    0 < v ∧ 0 ≤ u/v ∧ u/v < 1 := by
  have hpos : 0 < v := by linarith
  exact ⟨hpos, div_nonneg hp hpos.le, (div_lt_one hpos).mpr (by linarith)⟩

theorem pb_balance {ι : Type} (hi lo : Finset ι) (f : ι → ℝ)
    (h : 0 < ∑ i ∈ lo, f i) :
    (∑ i ∈ hi, f i) -
      ∑ j ∈ lo, ((∑ i ∈ hi, f i) / (∑ i ∈ lo, f i)) * f j = 0 := by
  rw [← Finset.mul_sum, div_mul_cancel₀ _ h.ne', sub_self]

theorem pb_switch (s P C : ℝ) :
    s*C - min s 0*(P+C) = |s| * (if s < 0 then P else C) := by
  split_ifs with h
  · rw [min_eq_left h.le, abs_of_neg h]
    ring
  · rw [min_eq_right (le_of_not_gt h), abs_of_nonneg (le_of_not_gt h)]
    ring

theorem pb_remove (x y t u v : ℝ) (hv : 0 < v) :
    (x - t*u) - (u/v)*(y - t*v) = x - (u/v)*y := by
  field_simp
  ring

theorem pb_jump (x y t u v δ : ℝ) (hv : 0 < v) :
    (x+t*δ) - ((u+δ)/v)*y - (x - (u/v)*y) = δ*(t-y/v) := by
  field_simp
  ring

end B33

#print axioms B33.pb_cover
#print axioms B33.pb_lower
#print axioms B33.pb_gap
#print axioms B33.pb_mass
#print axioms B33.pb_balance
#print axioms B33.pb_switch
#print axioms B33.pb_remove
#print axioms B33.pb_jump
