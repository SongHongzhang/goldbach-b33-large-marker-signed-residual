import Mathlib

namespace B33
open Finset

theorem pb_share {a b c : ℝ}
    (ha : 1.728 ≤ a) (hb : 0.023 ≤ b) (hc : c ≤ 0.892) :
    2/3*(a+c) ≤ a+b := by
  linarith

theorem pb_markers :
    (1 : ℝ)/0.5785 ≥ 1.728 ∧ (0.229 : ℝ)-0.206 = 0.023 ∧
    (0.38 : ℝ)+0.512 = 0.892 ∧ (0.2631 : ℝ) > 0.24995 := by
  norm_num

theorem pb_lower {p x b c m₁ m₂ e r : ℝ}
    (hx : b ≤ x) (hr : m₁ ≤ p+b+e) (hh : 2/3*m₂ ≤ m₁+r)
    (he : p+c ≤ m₂+e) :
    2/3*(p+c)-(p+x) ≤ (5/3)*e+r := by
  linarith

theorem pb_part {p x c e : ℝ} (h : 2/3*(p+c)-(p+x) ≤ e) :
    c-x ≤ (p+c)/3 + e := by
  linarith

theorem pb_gate {a b g l r : ℝ} (hp : l < a+b)
    (h : r-l ≤ b) (ha : l < g+a) :
    r < g+a+b ∧ l < a+b := by
  constructor <;> linarith

theorem pb_abs {u v w : ℝ} (h : |u-v| ≤ w) :
    u ≤ v+w ∧ v ≤ u+w := by
  rw [abs_le] at h
  constructor <;> linarith

theorem pb_sum {ι : Type*} (S : Finset ι) (A C F : ι → ℝ)
    (h : ∀ i ∈ S, F i ≤ A i) :
    ∑ i ∈ S, max (C i - A i) 0 ≤ ∑ i ∈ S, |C i-F i| := by
  apply sum_le_sum
  intro i hi
  exact max_le ((sub_le_sub_left (h i hi) _).trans (le_abs_self _)) (abs_nonneg _)

theorem pb_diff {a b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) :
    |a-c| ≤ |a-b| + (b+c) := by
  calc
    _ ≤ |a-b|+|b-c| := abs_sub_le a b c
    _ ≤ _ := by
      have h := abs_sub b c
      rw [abs_of_nonneg hb, abs_of_nonneg hc] at h
      linarith

end B33

#print axioms B33.pb_share
#print axioms B33.pb_markers
#print axioms B33.pb_lower
#print axioms B33.pb_part
#print axioms B33.pb_gate
#print axioms B33.pb_abs
#print axioms B33.pb_sum
#print axioms B33.pb_diff
