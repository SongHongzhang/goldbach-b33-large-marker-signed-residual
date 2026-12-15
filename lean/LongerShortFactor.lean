import Mathlib

namespace B33

open Finset

theorem ls_swap {a q r i : ℝ} (ha : 0.507 < q) (hs : a+q ≤ 1.0855)
    (hg : 0.00005 ≤ a-q) (hr : 0.12495 < r ∧ r < 0.14805)
    (hi : 0 ≤ i ∧ i ≤ 0.0625) :
    0.54645 < 1-a+r ∧ 1-a+r < 0.64105 ∧ 0.35895 < a-r ∧
    r+i < 0.21055 ∧ q+i-a+r < 0.2105 ∧ q+i-a+r+0.00005 ≤ r+i := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem ls_budget {h u y : ℝ} (hh : h ≤ 0.2105)
    (hu : u ≤ 0.21055) (hy : 0.507 ≤ y) :
    2*h-y ≤ -0.086 ∧ (1+h)/2+u-0.8203125 ≤ -0.0045125 := by
  constructor <;> linarith

theorem ls_middle {s a q d i : ℝ} (hs : 0.14805 ≤ s ∧ s ≤ 0.18745)
    (ha : a+q ≤ 1.0855) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) :
    a+q+d+i-1+0.00005 ≤ s+d ∧ s+d ≤ 0.24995 := by
  constructor <;> linarith

theorem ls_cross {x y : ℝ} (hy : y ≤ 0.0394) :
    (x < 0.08555 → x+y < 0.12495) ∧ (x < 0.14805 → x+y < 0.18745) := by
  constructor <;> intro h <;> linarith

theorem ls_stop {ι : Type*} [DecidableEq ι] (a : ι) (s : Finset ι)
    (ha : a ∉ s) : (∑ t ∈ (insert a s).powerset, (-1:ℝ)^t.card) = 0 := by
  rw [Finset.sum_powerset_insert ha]
  rw [← Finset.sum_add_distrib]
  apply sum_eq_zero
  intro t ht
  have hn : a ∉ t := fun h => ha ((mem_powerset.mp ht) h)
  rw [card_insert_of_notMem hn, pow_succ]
  ring

theorem ls_log {ι : Type*} (s : Finset ι) (w : ι → ℝ) (x : ℝ) :
    (∑ i ∈ s, w i) - (∑ i ∈ s with w i ≤ x, w i) = ∑ i ∈ s with x < w i, w i := by
  have h := sum_filter_add_sum_filter_not s (fun i => w i ≤ x) w
  simp only [not_le] at h
  linarith

theorem ls_count {a q : ℝ} {l k : ℕ}
    (ha : a+q ≤ 1.0855) (hq : 0.507 < q) (hg : 0.00005 ≤ a-q)
    (hl : 0.18745*(l:ℝ) ≤ a) (hk : 0.12495*(k:ℝ) ≤ q) :
    l ≤ 3 ∧ k ≤ 4 ∧ (l = 3 → 0.56235 ≤ a) := by
  have h1 : (l:ℝ) < 4 := by linarith
  have h2 : (k:ℝ) < 5 := by linarith
  have u : l < 4 := by exact_mod_cast h1
  have v : k < 5 := by exact_mod_cast h2
  refine ⟨by omega, by omega, ?_⟩
  intro e
  subst l
  norm_num at hl
  linarith

theorem ls_three {a q d i x y z T v : ℝ}
    (hq : 0.507 < q) (hs : a+q ≤ 1.0855)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (hv : a+d-q-i ≤ v) (ht : T = min 0.2631 (0.24995+v/4))
    (hu : x+y+z ≤ a)
    (hm : x+d > T ∧ y+d > T ∧ z+d > T)
    (hv0 : 0 ≤ v) : False := by
  rcases le_total (0.2631:ℝ) (0.24995+v/4) with h|h
  · rw [min_eq_left h] at ht
    linarith
  · rw [min_eq_right h] at ht
    linarith

end B33

#print axioms B33.ls_swap
#print axioms B33.ls_budget
#print axioms B33.ls_middle
#print axioms B33.ls_cross
#print axioms B33.ls_stop
#print axioms B33.ls_log
#print axioms B33.ls_count
#print axioms B33.ls_three
