import Mathlib

namespace B33
open Finset

theorem wc_spectrum {a y u t β : ℝ} (ha : a ≤ 0.51645) (hy : y ≤ 0.51645)
    (hu : 0.1381 ≤ u) (hu' : u ≤ 0.21055) (ht : t ≤ 0.0355)
    (hb : 1 ≤ β) (hb' : β ≤ 1+t) :
    let h := a+y+t-1
    h-u+t ≤ -0.0342 ∧ 2*h-y ≤ -0.379 ∧
      (max a y+y)/2+1.5*u-1+7*β/128+max (β/2-2*u) 0/4+
      7*(1+t-β)/64+t ≤ -0.0514 := by
  dsimp
  have hm := max_le ha hy
  rw [max_eq_left (show 0 ≤ β/2-2*u by linarith)]
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem wc_window {a y s d : ℝ} (ha : a ≤ 0.641) (hy : y ≤ 0.51645)
    (hd : 0.05255 < d) (hd' : d ≤ 0.0625)
    (hs : (0.1381 < s ∧ s < 0.14805) ∨ (0.2006 < s ∧ s < 0.21055)) :
    let u := if s < 0.15 then s+d else s
    a+y-1+0.00005 < u ∧ u < 0.21055 ∧ 3*u+(a+y-1) < 0.79 := by
  dsimp
  split <;> rcases hs with ⟨_,_⟩|⟨_,_⟩ <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem wc_factor {w b h : ℕ} (hw : w.Coprime b) (x : ℝ) :
    (if w*b ∣ h then (1 : ℝ) else 0) - (if b ∣ h then x else 0) =
      ((if w ∣ h then (1 : ℝ) else 0)-x) * (if b ∣ h then 1 else 0) := by
  have he : w*b ∣ h ↔ w ∣ h ∧ b ∣ h :=
    ⟨fun t => ⟨dvd_of_mul_right_dvd t, dvd_of_mul_left_dvd t⟩,
     fun t => hw.mul_dvd_of_dvd_of_dvd t.1 t.2⟩
  by_cases hb : b ∣ h <;> simp [he, hb]

theorem wc_sum (I : Finset ℕ) (w h : ℕ) (f : ℕ → ℝ)
    (hw : ∀ b ∈ I, w.Coprime b) :
    ∑ b ∈ I, f b * ((if w*b ∣ h then (1 : ℝ) else 0) -
        (if b ∣ h then 1/(w : ℝ) else 0)) =
    ((if w ∣ h then (1 : ℝ) else 0)-1/(w : ℝ)) *
        ∑ b ∈ I, if b ∣ h then f b else 0 := by
  rw [mul_sum]
  refine sum_congr rfl fun b hb => ?_
  rw [wc_factor (hw b hb)]
  by_cases hd : b ∣ h <;> simp [hd, mul_comm]

theorem wc_clear {q h : ℕ} (hq : 0 < q) (j : ℕ) :
    q*j ∣ q*h ↔ j ∣ h := by exact Nat.mul_dvd_mul_iff_left hq

theorem wc_error {a b c e : ℝ} (h : |b-c| ≤ e) :
    |(a-c)-(a-b)| ≤ e := by simpa [sub_sub_sub_cancel_left] using h

end B33
#print axioms B33.wc_spectrum
#print axioms B33.wc_window
#print axioms B33.wc_factor
#print axioms B33.wc_sum
#print axioms B33.wc_clear
#print axioms B33.wc_error
