import Mathlib

namespace B33

theorem gap_shift {x y t : ℝ}
    (hx : 0.10775 < x) (hx' : x < 0.11255)
    (hy : 0.17025 < y) (hy' : y < 0.17505)
    (ht : 0.0048 ≤ t) (ht' : t ≤ 0.05005) :
    (0.05005 ≤ x-t ∧ x-t ≤ 0.10775) ∧ (0.11255 ≤ x+t ∧ x+t ≤ 0.17025) ∧
    (0.11255 ≤ y-t ∧ y-t ≤ 0.17025) ∧ (0.17505 ≤ y+t ∧ y+t ≤ 0.23275) := by
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith

theorem gap_invert (A B C D E : ℝ) :
    let a := A+D
    let b := B+D
    let c := C+D+3*E
    a-D = A ∧ b+c-D-2*E = B+C+D+E := by
  dsimp
  constructor <;> ring

theorem gap_expand (U V M N T S : ℝ) :
    (U+M-T)*(V+N-S)-U*V-M*N =
      (U-T)*N+M*(V-S)+T*S-U*S-T*V := by ring

theorem gap_short {h a b x : ℝ} (hh : h ≤ 0.05+a+b)
    (ha : a ≤ 0.0625) (hb : b ≤ 0.060608)
    (hx : (0.10775 < x ∧ x < 0.11255) ∨ (0.17025 < x ∧ x < 0.17505)) :
    let L := h+0.00003
    let Q := 0.32030-h/2
    let u := if x < 0.15 then x+a else x
    (L ≤ u ∧ u ≤ Q) ∨ (L ≤ u+b ∧ u+b ≤ Q) := by
  dsimp
  rcases hx with ⟨_,_⟩ | ⟨_,_⟩ <;> split_ifs <;>
    first | linarith | (by_cases ht : x+a < h+0.00003 <;>
        by_cases ht' : x < h+0.00003 <;>
        first | (left; constructor <;> linarith) | (right; constructor <;> linarith))

theorem gap_spectrum {A R Y w : ℝ} (ha : A ≤ 0.6125)
    (hs : Y ≤ A-w) (hk : A-w+Y ≤ 0.49998) :
    let κ := A-w+Y
    let H := A+Y+R-1
    let m := A-R
    κ+R-H+Y/2+(m+H)/2-1+(max 0 (m+H-κ)+max 0 (0.5-κ))/2 ≤ -0.00001 := by
  dsimp
  simp only [max_def]
  split_ifs <;> linarith

theorem gap_pair {x y t v i j : ℝ} (hx : x ≤ 0.17505) (hy : y ≤ 0.17505)
    (ht : t ≤ 0.0048) (hv : v ≤ 0.0048) (hi : i ≤ 0.0625) (hj : j ≤ 0.0625) :
    let κ := x+y+t+v+i+j
    κ ≤ 0.4847 ∧ (κ-0.5)/2 ≤ -0.00765 := by
  dsimp
  constructor <;> linarith

theorem gap_mixed {x t i j z Z h : ℝ} (hx : x < 0.11255) (ht : t ≤ 0.0096)
    (hi : i ≤ 0.0625) (hj : j ≤ 0.0625) (hz : z ≤ Z)
    (hh : h ≤ 0.05+i+j) (hk : 0.49998 < z+x+t+i+j)
    (hn : ¬(h+0.00003 ≤ x+t+i ∧ x+t+i ≤ 0.32030-h/2)) :
    x+t < 0.11253 ∧ 0.26245 < z ∧ 0.52490 < z+Z := by
  push Not at hn
  have hv : x+t+i < h+0.00003 := by
    by_contra! hf
    linarith [hn hf]
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.gap_shift
#print axioms B33.gap_invert
#print axioms B33.gap_expand
#print axioms B33.gap_short
#print axioms B33.gap_spectrum
#print axioms B33.gap_pair
#print axioms B33.gap_mixed
