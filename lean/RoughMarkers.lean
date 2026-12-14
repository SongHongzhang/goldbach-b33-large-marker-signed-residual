import Mathlib

namespace B33

theorem rough_swap (P Q U V : ℝ) :
    P*Q-(U-P)*(V-Q) = U*(Q-V)+P*V := by ring

theorem rough_windows {p q i j l : ℝ} (h : p+q ≤ 1.05)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16)
    (hl : (0.05005 ≤ l ∧ l ≤ 0.10775) ∨
          (0.11255 ≤ l ∧ l ≤ 0.17025) ∨ (0.17505 ≤ l ∧ l ≤ 0.23275)) :
    let u := if l ≤ 0.10775 then l+i+j else if l ≤ 0.17025 then l+i else l
    p+i+q+j-1+0.00005 ≤ u ∧ u ≤ 0.23275 ∧
      (p+i+q+j)/2+u-0.8203125 ≤ -0.0000625 := by
  dsimp
  rcases hl with ⟨_, _⟩ | ⟨_, _⟩ | ⟨_, _⟩ <;> split_ifs <;>
    refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem rough_ranges {p q i j : ℝ} (hq : 0.5 < q) (ho : q ≤ p)
    (h : p+q ≤ 1.05) (hi : i ≤ 1/16) (hj : j ≤ 1/16) :
    p < 8*0.069 ∧ 1.5*(q+j)+0.05005+i-1 ≤ -0.0062 ∧ p+i-1 ≤ -0.3875 ∧
    2*(p+i+q+j-1)-min (p+i) (q+j) ≤ -0.2125 ∧
    q+j ≤ 0.5875 ∧ 2*(p+i)+0.05005+j-1 ≤ 0.33755 := by
  rw [min_def]
  split <;> refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem rough_gaps {x y v : ℝ} (hx : 0.10775 < x) (hy : 0.10775 < y)
    (hx' : x < 0.11255) (hy' : y < 0.11255)
    (hv : 0.0048 ≤ v) (hu : v < 0.05005) :
    0.17505 ≤ x+y ∧ x+y ≤ 0.23275 ∧ 0.11255 ≤ x+v ∧ x+v ≤ 0.17025 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem rough_three {p x y v : ℝ} {m k : ℕ}
    (hp : 0.5234 < p) (hu : p < 0.55)
    (hx : (m:ℝ)*0.10775 ≤ x) (hx' : x ≤ (m:ℝ)*0.11255)
    (hy : (k:ℝ)*0.17025 ≤ y) (hy' : y ≤ (k:ℝ)*0.17505)
    (hm : m ≤ 1) (hv : v < 0.0048) (hv' : 0 ≤ v) (he : p=x+y+v) :
    m = 0 ∧ k = 3 := by
  have hk : k ≤ 3 := by
    by_contra! h
    have hh : (4:ℝ) ≤ k := by exact_mod_cast (show 4 ≤ k by omega)
    linarith [Nat.cast_nonneg (α := ℝ) m]
  interval_cases m <;> interval_cases k <;> norm_num at * <;> linarith

theorem rough_free {p i j w l : ℝ} (hp : p ≤ 0.55)
    (hi : i ≤ 0.0625) (hj : j ≤ 0.0625) (hl : l ≤ 0.05005)
    (hw : 0.23275 < w ∨ p-w+l ≤ 2*0.17505+0.0048) :
    p+i-w+(l+j) ≤ 0.49230 := by
  rcases hw with h | h <;> linarith

theorem rough_spectral {A R Y w : ℝ} (hk : A-w+Y ≤ 0.49230)
    (hs : 2*A+Y-1 ≤ 0.33755) :
    let κ := A-w+Y
    let H := A+Y+R-1
    let m := A-R
    let e := κ+R-H+Y/2+(m+H)/2-1+(max 0 (m+H-κ)+max 0 (0.5-κ))/2
    m+H-κ=A+w-1 ∧ e=(max κ (2*A+Y-1)-0.5)/2 ∧ e ≤ -0.00385 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.rough_swap
#print axioms B33.rough_windows
#print axioms B33.rough_ranges
#print axioms B33.rough_gaps
#print axioms B33.rough_three
#print axioms B33.rough_free
#print axioms B33.rough_spectral
