import Mathlib

namespace B33

open Finset

theorem stable_sign_weight {x y t : ℝ} (h : |x-y| ≤ t) :
    max (max x 0 - t) 0 ≤ max y 0 := by
  have ht := (abs_nonneg _).trans h
  have hxy := (abs_le.mp h).2
  refine max_le ?_ (le_max_right _ _)
  rw [sub_le_iff_le_add]
  exact max_le (by linarith [le_max_left y 0]) (by linarith [le_max_right y 0])

theorem stable_jump {x y : ℝ} (h : |x-y| = 1) :
    1 ≤ |x| + |y| := by
  rw [← h]
  exact abs_sub _ _

theorem stable_margin {p m loss : ℝ} (hs : 0.37 ≤ p + m)
    (hd : |p-m| ≤ 0.01) (hl : loss ≤ 0.05) :
    0.13 ≤ min p m - loss := by
  obtain ⟨h1,h2⟩ := abs_le.mp hd
  rw [le_sub_iff_add_le]
  exact le_min (by linarith) (by linarith)

theorem stable_series_piece {ι : Type*} [DecidableEq ι] (s : Finset ι) (a : ι)
    (f : ι → ℝ) (ha : a ∈ s) (hf : f a = 1)
    (ht : ∑ i ∈ s.erase a, |f i| ≤ 3/4) :
    1/4 ≤ ∑ i ∈ s, f i := by
  have hx := abs_sum_le_sum_abs f (s.erase a)
  have hn := (abs_le.mp (hx.trans ht)).1
  rw [← add_sum_erase s f ha, hf]
  linarith

theorem central_support {x p q n N : ℝ} (hN : 0 < N) (hn : N ≤ n) (hn' : n ≤ 2*N)
    (hx : 0.45*n ≤ x) (hx' : x ≤ 0.55*n) (hp : 0 < p) (hq : p ≤ q) (hq' : q ≤ 2*p) :
    0.2*N/p ≤ x/q ∧ x/p ≤ 1.2*N/p ∧
    0.45*n ≤ n-x ∧ n-x ≤ 0.55*n := by
  have hq0 := hp.trans_le hq
  refine ⟨?_, ?_, by linarith, by linarith⟩
  · rw [div_le_div_iff₀ hp hq0]
    nlinarith [mul_le_mul_of_nonneg_left hq' hN.le,
      mul_le_mul_of_nonneg_right (show 0.45*N ≤ x by linarith) hp.le]
  · exact div_le_div_of_nonneg_right (by linarith) hp.le

#print axioms stable_sign_weight
#print axioms stable_jump
#print axioms stable_margin
#print axioms stable_series_piece
#print axioms central_support
end B33
