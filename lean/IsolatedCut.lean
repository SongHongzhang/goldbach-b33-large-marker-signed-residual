import Mathlib

namespace B33

open Finset

theorem ic_jump {u v : ℝ} (h : |v-u| = 1) : 1 ≤ |u|+|v| := by
  rw [← h, add_comm]
  exact abs_sub _ _

theorem ic_pair {u v a b w : ℝ} (hu : w ≤ a) (hv : w ≤ b)
    (hw : 0 ≤ w) (h : |v-u| = 1) :
    w ≤ a*|u|+b*|v| := by
  calc
    w = w*1 := by ring
    _ ≤ w*(|u|+|v|) := mul_le_mul_of_nonneg_left (ic_jump h) hw
    _ ≤ _ := by rw [mul_add]; gcongr

theorem ic_separate {d e x y : ℝ} (he : d+2 ≤ e)
    (hx : x ≤ d+1/2) (hy : e-1/2 ≤ y) : x < y := by
  linarith

theorem ic_double {x y c : ℝ} (hx : |x-c| ≤ 2) (hy : |y-c| ≤ 2) :
    |x-y| ≤ 4 := by
  rw [abs_le] at *
  constructor <;> linarith

theorem ic_block {i j m : ℕ} (h : i ≤ j*m) :
    (2:ℝ)^i / 2^(j*m) ≤ 1 := by
  rw [div_le_one (by positivity)]
  exact pow_le_pow_right₀ (by norm_num) h

theorem ic_average {ι : Type} (s : Finset ι) (w g : ι → ℝ) (K : ℝ)
    (h : (∑ i ∈ s, w i*(K-g i)) ≤ (K/2)*(∑ i ∈ s, w i)) :
    (K/2)*(∑ i ∈ s, w i) ≤ ∑ i ∈ s, w i*g i := by
  simp only [mul_sub, sum_sub_distrib, ← sum_mul] at h
  linarith

theorem ic_prime_window {u d x : ℝ} (hd : 1 < d) (hu : d+1/2 < u)
    (hx : d-1/2 ≤ x ∧ x ≤ d+1/2) : 0 < x ∧ 0 < u-x := by
  constructor <;> linarith

theorem ic_power {b : ℝ} (hb : 0 < b) (h : b*Real.log 2 = 1) :
    b*(Real.log 2 + 1 + Real.log (Real.log 2))-1 =
      1-(1-b+b*Real.log b) := by
  have hi : Real.log 2 = b⁻¹ := by
    apply mul_left_cancel₀ hb.ne'
    rw [h, mul_inv_cancel₀ hb.ne']
  have hh : Real.log (Real.log 2) = -Real.log b := by
    rw [hi, Real.log_inv]
  rw [hh]
  linarith


theorem ic_rotation {k : ℕ} (hk : 0 < k) (F : ℕ → ℤ) (hf : F k = F 0) :
    ∃ j < k, ∀ i ≤ k, (if j+i ≤ k then F (j+i) else F (j+i-k)) - F j ≤ 0 := by
  obtain ⟨j, hj, hmax⟩ := Finset.exists_max_image (range k) F
    ⟨0, mem_range.mpr hk⟩
  refine ⟨j, mem_range.mp hj, ?_⟩
  intro i hi
  apply sub_nonpos.mpr
  split_ifs with h
  · rcases eq_or_lt_of_le h with he|hl
    · rw [he,hf]
      exact hmax 0 (mem_range.mpr hk)
    · exact hmax _ (mem_range.mpr hl)
  · have := mem_range.mp hj
    exact hmax _ (mem_range.mpr (by omega))

theorem ic_rotation_sum {ι : Type} (s : Finset ι) (k : ℕ)
    (g : ι → ℕ → ℝ) (B : ℝ)
    (h : ∀ x ∈ s, 1 ≤ ∑ j ∈ range k, g x j)
    (he : ∀ j ∈ range k, ∑ x ∈ s, g x j = B) :
    (s.card : ℝ) ≤ k*B := by
  have hh := Finset.sum_le_sum h
  rw [Finset.sum_comm (s := s) (t := range k) (f := g)] at hh
  rw [Finset.sum_congr rfl he] at hh
  simpa using hh


theorem ic_both {x y a : ℝ} (hs : a ≤ x+y) (hd : |x-y| ≤ a/2) :
    a/4 ≤ x ∧ a/4 ≤ y := by
  rw [abs_le] at hd
  constructor <;> linarith

theorem ic_diff (s : Finset ℕ) (f : ℕ → ℝ) (M : ℝ)
    (hf : ∀ i ∈ s, |f i| ≤ M) :
    |∑ i ∈ s, f i| ≤ s.card*M := by
  refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
  simpa using (Finset.sum_le_sum hf)

end B33

#print axioms B33.ic_jump
#print axioms B33.ic_pair
#print axioms B33.ic_separate
#print axioms B33.ic_double
#print axioms B33.ic_block
#print axioms B33.ic_average
#print axioms B33.ic_prime_window
#print axioms B33.ic_power
#print axioms B33.ic_rotation
#print axioms B33.ic_rotation_sum
#print axioms B33.ic_both
#print axioms B33.ic_diff
