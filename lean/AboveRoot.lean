import Mathlib

namespace B33
open Finset

theorem ar_monotone {x y u b v : ℝ} (hx : x ≤ b) (hy : y ≤ b) (hu : u ≤ v) :
    let h := x+y-1
    2*h+u-(x+y-u)/2+max 0 (y-x)/2+7/64*(1+h+u)
      ≤ 103/32*(b+v/2)-2 := by
  dsimp only
  rcases max_choice (0:ℝ) (y-x) with h | h <;> rw [h] <;> linarith

theorem ar_split {s x y u : ℝ} (hx : x-u ≤ s) (hy : y ≤ s+1/16)
    (hs : s < 64/103-3/32) :
    x+y-1-u ≤ 2*s-15/16 ∧ 103/32*(s+1/16+(1/16)/2)-2 < 0 := by
  constructor <;> linarith

theorem ar_empty {s x y : ℝ} (hx : x ≤ s+1/16) (hy : y ≤ s+1/16)
    (hs : s < 64/103-1/16) :
    x+y-1 ≤ 2*s-7/8 ∧ 103/32*(s+1/16)-2 < 0 := by
  constructor <;> linarith

theorem ar_zero {x y : ℝ} (hx : x ≤ 64/103) (hy : y ≤ 64/103) :
    2*(x+y-1)-y ≤ -14/103 := by linarith

theorem ar_block :
    (0.5234 : ℝ) < 64/103-3/32 ∧ 2*(0.5234:ℝ)-15/16 = 0.1093 ∧
    (103/32 : ℝ)*(0.5234+3/32)-2 = -0.0135484375 ∧
    (64/103:ℝ)-1/16+1/3 < 0.893 := by norm_num

theorem ar_identity (s : ℝ) : (2*s-7/8)-(2*s-15/16) = 1/16 := by ring

theorem ar_scale {X N t : ℝ} (ht : 0 < t)
    (hX : X ≤ N*t) : X / t ≤ N := by
  exact (div_le_iff₀ ht).mpr hX

theorem ar_card {ι : Type*} [DecidableEq ι] (A B : Finset ι) {K : ℕ}
    (ha : A.card ≤ K) (hb : B.card ≤ K) : (A ∪ B).card ≤ 2*K := by
  exact (card_union_le A B).trans (by omega)

end B33
#print axioms B33.ar_monotone
#print axioms B33.ar_split
#print axioms B33.ar_empty
#print axioms B33.ar_zero
#print axioms B33.ar_block
#print axioms B33.ar_identity
#print axioms B33.ar_scale
#print axioms B33.ar_card
