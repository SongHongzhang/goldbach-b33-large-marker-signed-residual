import Mathlib

namespace B33
open Finset

theorem ma_phase {Z k n a d v j : ℝ} (hd : d ≠ 0)
    (h : n-Z*(a+v) = j*d) :
    (Z*a-n)*k/d = -v*(Z*k/d)-j*k := by
  field_simp
  linear_combination -k*h

theorem ma_parts (m : ℕ) (f s : ℕ → ℂ) :
    ∑ j ∈ range m, f j * (s (j+1)-s j) =
      f m * s m - f 0 * s 0 + ∑ j ∈ range m, (f j - f (j+1)) * s (j+1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun j => (f j-f (j+1)) * s (j+1))]
    ring

theorem ma_abel (m : ℕ) (f s : ℕ → ℂ) (hs : s 0 = 0)
    {B : ℝ} (hh : ∀ i ≤ m, ‖s i‖ ≤ B) :
    ‖∑ j ∈ range m, f j * (s (j+1)-s j)‖ ≤
    (‖f m‖ + ∑ j ∈ range m, ‖f j - f (j+1)‖) * B := by
  rw [ma_parts, hs, mul_zero, sub_zero, add_mul, sum_mul]
  apply (norm_add_le _ _).trans
  refine add_le_add ?_ ((norm_sum_le _ _).trans ?_)
  · rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (hh _ le_rfl) (norm_nonneg _)
  · refine sum_le_sum fun i hi => ?_
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (hh _ (mem_range.mp hi)) (norm_nonneg _)

theorem ma_short {H d : ℝ} (hd : 0 < d) (hh : d ≤ H) :
    (1+d/H)/d ≤ 2/d := by
  have h : 0 < H := hd.trans_le hh
  exact div_le_div_of_nonneg_right (by linarith [(div_le_one h).mpr hh]) hd.le

theorem ma_long {H d : ℝ} (hh : 0 < H) (hd : H ≤ d) :
    (1+d/H)/d ≤ 2/H := by
  have h := hh.trans_le hd
  field_simp
  linarith

theorem ma_nested {b j n : ℕ} (hj : j ∣ b) (hb : b ∣ n) : j ∣ n :=
  dvd_trans hj hb

theorem ma_geometric {d H V : ℝ} (hd : 0 < d) (hh : 0 < H) (hv : 0 < V) :
    H/d * min (d/H) (d/V) = min 1 (H/V) := by
  rw [mul_min_of_nonneg _ _ (div_pos hh hd).le]
  field_simp

theorem ma_total {ι : Type*} (I : Finset ι) (f : ι → ℝ) (B : ℝ) :
    ∑ i ∈ I, f i * B = (∑ i ∈ I, f i) * B := (sum_mul I f B).symm

end B33
#print axioms B33.ma_phase
#print axioms B33.ma_parts
#print axioms B33.ma_abel
#print axioms B33.ma_short
#print axioms B33.ma_long
#print axioms B33.ma_nested
#print axioms B33.ma_geometric
#print axioms B33.ma_total
