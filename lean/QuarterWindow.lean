import Mathlib

namespace B33
open Finset

theorem quarter_intervals {p q i j l loss δ : ℝ} (h : p+q ≤ 17/16-2*δ)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : 1/16-δ ≤ l) (hu : l ≤ 1/4-δ)
    (ha : 0 ≤ loss) (hb : loss ≤ δ/2) :
    let u := (if l ≤ 1/8-δ then l+i+j else if l ≤ 3/16-δ then l+i else l) - loss
    p+i+q+j-1+δ/2 ≤ u ∧ u ≤ 1/4-δ := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem quarter_lengths {p q i j l w δ : ℝ}
    (hp : p < 9/16-2*δ) (hq : q < 9/16-2*δ)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : l ≤ 1/16-δ)
    (hw : p - w ≤ (p + (1/16-δ))/2) (hd : 0 < δ) (he : δ ≤ 0.00005) :
    p < 8*0.0704 ∧ p-2*(1/4-δ) < 1/16 ∧
    p+i-w+l+j < 1/2-5*δ/2 ∧ 2*(p+i)+l+j-1 < 3/8-5*δ ∧
    q+j < 5/8 ∧ p < 3*(1/4-δ) := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

noncomputable def quarterCost (h u v : ℝ) :=
  max ((h-1)/2+1.5*u) (2*u-0.5-v/2) + max 0 (0.25-u)

theorem quarter_first {h u : ℝ} (hh : h ≤ 3/16) (hu : u ≤ 17/64) :
    (h-1)/2 + 1.5*u + max 0 (0.25-u) ≤ -1/128 := by
  rw [max_def]
  split_ifs <;> linarith

theorem quarter_trim {h u v δ : ℝ} (hh : h ≤ 3/16) (hv : 0 ≤ v)
    (hd : 0 < δ) (he : δ ≤ 0.00005) (hu : u ≤ 1/4-δ) :
    quarterCost h u v ≤ -δ := by
  have H := quarter_first hh (show u ≤ 17/64 by linarith)
  unfold quarterCost
  rw [max_def, max_def]
  split_ifs <;> linarith

theorem quarter_imbalance {h u v δ : ℝ} (hh : h ≤ 3/16) (hu : u ≤ 17/64)
    (he : δ ≤ 0.00005) :
    -δ/2 < quarterCost h u v ↔
      v < δ + 2*(u-1/4) + 2 * max 0 (u-1/4) := by
  have H := quarter_first hh hu
  unfold quarterCost
  rw [max_def] at H
  simp only [max_def]
  split_ifs at * <;> constructor <;> intro h1 <;> linarith

theorem quarter_density {p q i j u : ℝ} (hpq : p+q ≤ 17/16)
    (ho : q ≤ p) (hq : 0.5 < q) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+i+q+j)/2+u+max 0 (u-0.25)/2) :
    u ≤ 17/64 ∧ 0.031225 < i+j ∧ 0.0156125 < max i j := by
  rw [max_def] at hs
  rw [max_def]
  split_ifs at * <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem quarter_gap {p q i j u δ : ℝ}
    (hj : j ≤ 1/16) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+i+q+j)/2+u+max 0 (u-0.25)/2)
    (hq : 0.5 < q)
    (hv : |(p+i)-(q+j)| < δ + 2*(u-1/4) + 2*max 0 (u-1/4)) :
    2.89060 < 5.5*q+2*j+δ ∧ 2.76560 < 5.5*q+δ := by
  have h1 := (le_abs_self _).trans_lt hv
  rw [max_def] at h1 hs
  split_ifs at * <;> constructor <;> linarith

end B33

#print axioms B33.quarter_intervals
#print axioms B33.quarter_lengths
#print axioms B33.quarter_first
#print axioms B33.quarter_trim
#print axioms B33.quarter_imbalance
#print axioms B33.quarter_density
#print axioms B33.quarter_gap
