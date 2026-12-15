import Mathlib

namespace B33

theorem middle_region {p q i j : ℝ} (hr : q ≤ 0.507)
    (hp : p+4.5*q > 2.82805) (hu : p < 3*q-0.9374)
    (hi : i ≤ 0.01401) (hj : j ≤ 1/16) :
    0.54655 < p ∧ p < 0.5836 ∧ p+q < 1.0906 ∧
    p+i+q+j-1 < 0.16711 ∧ p+q-4*0.24995 < 0.091 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem middle_selection {p q i j l w : ℝ} (h : p+q < 1.0906)
    (hi : i ≤ 0.01401) (hj : j ≤ 1/16)
    (hl : 0.091 ≤ l) (hl' : l ≤ 0.24995) (hw : 0 ≤ w) (hw' : w ≤ 0.00004) :
    let u := (if l ≤ 0.125 then l+i+j else if l ≤ 0.1874 then l+j else l)-w
    p+i+q+j-1+0.0002 ≤ u ∧ u ≤ 0.24995 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem middle_long {p i j l b w : ℝ} (hp : p ≤ 0.5836)
    (hi : i ≤ 1/16) (hs : i+j ≤ 0.07651)
    (hl : l+b < 0.091) (hb : 0 ≤ b) (hw : p-w ≤ (p+b)/2) :
    p+i-w+l+j < 0.45931 ∧ 2*(p+i)+l+j-1 < 0.446 := by
  constructor <;> linarith

theorem middle_reverse {u v w z p q : ℝ} (hu : 0.24995 < u) (hv : 0.24995 < v)
    (hw : 0.24995 < w) (hz : 0.24995 < z) (h : p+q < 1.0906) :
    (p-u-v)+(q-w-z) < 0.091 := by linarith

theorem middle_cut {a y u : ℝ} (ha : y ≤ a) (hu : u ≤ 0.2535)
    (hs : (a+y)/2+u+max 0 (u-0.25)/2 > 0.82030)
    (hv : a-y < 0.00008+2*(u-0.25)+2*max 0 (u-0.25)) :
    0.24996 < u ∧ 0.55801 < y ∧
    0.99999 < (a+y)/2+1.5*u+y-0.5+max 0 (0.25-u) := by
  simp only [max_def] at *
  split_ifs at * <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem middle_density {p q i j : ℝ}
    (hq : q ≤ 0.507) (hi : i ≤ 0.01401)
    (hy : 0.55801 < min (p+i) (q+j)) :
    0.05101 < j ∧ i < j ∧ 0.544 < p := by
  rw [lt_min_iff] at hy
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem middle_witness :
    let p : ℚ := 0.565
    let q : ℚ := 0.506
    let i : ℚ := 0.002
    let j : ℚ := 0.061
    let u : ℚ := q/2
    2.82805 < p+4.5*q ∧ p < 3*q-0.9374 ∧
    i < 2*q-1 ∧ p+i = q+j ∧ (p+i+q+j)/2+u+(u-0.25)/2 > 0.82030 := by
  norm_num

end B33

#print axioms B33.middle_region
#print axioms B33.middle_selection
#print axioms B33.middle_long
#print axioms B33.middle_reverse
#print axioms B33.middle_cut
#print axioms B33.middle_density
#print axioms B33.middle_witness
