import Mathlib

namespace B33
open Finset

theorem qm_ranges {a j q x : ℝ} (ha : a ≤ 0.004975) (hj : j ≤ 0.000001)
    (hq : q ≤ 0.511475) (hx : x ≤ 0.641) :
    a+j ≤ 0.004976 ∧ q+(a+j) ≤ 0.516451 ∧ q+(a+j)+(a+j) ≤ 0.521427 ∧
    x+(a+j) ≤ 0.645976 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem qm_spectrum {a y u t β : ℝ} (ha : a ≤ 0.516451) (hy : y ≤ 0.516451)
    (hu : 0.1381 ≤ u) (hu' : u ≤ 0.215526) (ht : t ≤ 0.0355)
    (hb : 1 ≤ β) (hb' : β ≤ 1+t) :
    let h := a+y+t-1
    h-u+t ≤ -0.034198 ∧ 2*h-y ≤ -0.379647 ∧
      (max a y+y)/2+1.5*u-1+7*β/128+max (β/2-2*u) 0/4+
      7*(1+t-β)/64+t ≤ -0.04645 := by
  dsimp
  have hm := max_le ha hy
  rw [max_eq_left (show 0 ≤ β/2-2*u by linarith)]
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem qm_window {x y s d b : ℝ} (hx : x ≤ 0.641) (hy : y ≤ 0.516451)
    (hd : 0.0582357 < d) (hd' : d ≤ 0.0625) (hb : 0 ≤ b) (hb' : b ≤ 0.004976)
    (hs : (0.1381 < s ∧ s < 0.14805) ∨ (0.2006 < s ∧ s < 0.21055)) :
    let u := (if s < 0.15 then s+d else s)+b
    0.1963357 < u ∧ u < 0.215526 ∧ x+y-1+0.038 < u ∧
      3*u+(x+y-1) < 0.804029 := by
  dsimp
  split <;> rcases hs with ⟨_,_⟩|⟨_,_⟩ <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem qm_outer {q s b c : ℝ} (hq : 0.507 < q) (hs : s < 0.21055)
    (hc : c ≤ b) : 0.29645 < q+b-(s+c) := by linarith

theorem qm_clear {q a h : ℕ} (hqa : 0 < q*a) (w : ℕ) :
    q*a*w ∣ q*a*h ↔ w ∣ h := Nat.mul_dvd_mul_iff_left hqa

theorem qm_center (I : Finset ℕ) (h : ℕ) (f : ℕ → ℝ) :
    (∑ w ∈ I, if w ∣ h then f w else 0) - ∑ w ∈ I, f w / w =
      ∑ w ∈ I, f w * ((if w ∣ h then 1 else 0) - 1 / (w : ℝ)) := by
  rw [← sum_sub_distrib]
  refine sum_congr rfl fun w _ => ?_
  split <;> ring

theorem qm_dual {ι : Type*} (I : Finset ι) (f : ι → ℝ) (b : ℝ)
    (H : ∀ z : ι → ℝ, (∀ i, |z i| ≤ 1) → |∑ i ∈ I, z i * f i| ≤ b) :
    ∑ i ∈ I, |f i| ≤ b := by
  let z := fun i => if 0 ≤ f i then (1 : ℝ) else -1
  have hz : ∀ i, |z i| ≤ 1 := by
    intro i
    unfold z
    split <;> norm_num
  have e : ∀ i, z i * f i = |f i| := by
    intro i
    unfold z
    split
    · rename_i h
      simp [abs_of_nonneg h]
    · rename_i h
      simp [abs_of_neg (lt_of_not_ge h)]
  simpa only [e] using le_trans (le_abs_self _) (H z hz)

end B33
#print axioms B33.qm_ranges
#print axioms B33.qm_spectrum
#print axioms B33.qm_window
#print axioms B33.qm_outer
#print axioms B33.qm_clear
#print axioms B33.qm_center
#print axioms B33.qm_dual
