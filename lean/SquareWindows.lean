import Mathlib

namespace B33

theorem wide_spectral {A R Y w : ℝ} (hk : A-w+Y ≤ 0.490675)
    (hs : 2*A+Y-1 ≤ 0.36095) :
    let κ := A-w+Y
    let H := A+Y+R-1
    let m := A-R
    let e := κ+R-H+Y/2+(m+H)/2-1+(max 0 (m+H-κ)+max 0 (0.5-κ))/2
    m+H-κ=A+w-1 ∧ e=(max κ (2*A+Y-1)-0.5)/2 ∧ e ≤ -0.0046625 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

noncomputable def wideE (h u : ℝ) :=
  (1+h)/2+u+max 0 (u-0.25)/2-0.8203125

noncomputable def wideC (h u v : ℝ) :=
  max ((h-1)/2+1.61*u) (2*u-0.5-v/2) + max 0 (0.25-u) +
  0.28*max 0 (wideE h u+0.000025)

theorem wide_cut {h u : ℝ} (hh : h ≤ 0.1828) (hu : u ≤ 0.26445)
    (hc : -0.0000125 < wideE h u) :
    let e := wideE h u
    let w := 2.56*(e+0.000025)
    0.2289 < u ∧ e ≤ 0.0427625 ∧ 0 < w ∧
      0.073264 ≤ h-w ∧ 0.0021 < u-h-0.044 ∧
      e+7*w/64-h/2 ≤ -0.036657 ∧
      e-(0.5-7/64)*w = -0.000025 := by
  dsimp [wideE] at *
  rw [max_def] at *
  split_ifs at * <;> refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem wide_main {h u v : ℝ} (he : -0.0000125 < wideE h u) :
    (h-1)/2+1.5*u+max 0 (0.25-u)+max (0.11*u) ((u-h-v)/2)+
      7/64*(2.56*(wideE h u+0.000025)) = wideC h u v := by
  unfold wideC
  rw [max_eq_right (show 0 ≤ wideE h u+0.000025 by linarith),
    max_def (0.11*u), max_def ((h-1)/2+1.61*u)]
  split_ifs <;> linarith

theorem wide_trim {h u v : ℝ} (hh : h ≤ 0.1828) (hu : u ≤ 0.24535) (hv : 0 ≤ v) :
    wideC h u v ≤ -0.0000405 := by
  unfold wideC wideE
  rw [max_eq_left (show u-0.25 ≤ 0 by linarith),
    max_eq_right (show 0 ≤ 0.25-u by linarith), max_def, max_def]
  split_ifs <;> linarith

theorem wide_inner {h u v : ℝ} (hh : h ≤ 0.178) (hu : u ≤ 0.2458) (hv : 0 ≤ v) :
    wideC h u v ≤ -0.0000405 := by
  unfold wideC wideE
  rw [max_eq_left (show u-0.25 ≤ 0 by linarith),
    max_eq_right (show 0 ≤ 0.25-u by linarith), max_def, max_def]
  split_ifs <;> linarith

theorem wide_extract {m l r : ℕ} (hl : 0 < l)
    (hm : m = l^2*r)
    (hmax : ∀ t : ℕ, t^2 ∣ m → t ≤ l) : Squarefree r := by
  intro p hp
  have h : (l*p)^2 ∣ m := by
    rw [hm, mul_pow]
    exact Nat.mul_dvd_mul_left _ (by simpa [pow_two] using hp)
  have hle : p ≤ 1 := Nat.le_of_mul_le_mul_left (by simpa using hmax _ h) hl
  have hn : p ≠ 0 := by
    rintro rfl
    simp at hp
    have hbad := hmax (l+1) (by simp [hm, hp])
    omega
  rw [show p = 1 by omega]
  exact isUnit_one

theorem wide_windows {p q i j l loss : ℝ} (h : p+q ≤ 1.0578)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : 0.05785 ≤ l) (hu : l ≤ 0.24535)
    (ha : 0 ≤ loss) (hb : loss ≤ 0.00001) :
    let u := (if l ≤ 0.12035 then l+i+j else if l ≤ 0.18285 then l+i else l) - loss
    p+i+q+j-1+0.00004 ≤ u ∧ u ≤ 0.24535 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem wide_lengths {p q i j l w : ℝ}
    (hp : p < 0.5578) (hq : q < 0.5578)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : l ≤ 0.05785)
    (hw : p - w ≤ (p + 0.05785)/2) :
    p < 8*0.0698 ∧ p-2*0.24535 < 0.0671 ∧
    p+i-w+l+j < 0.490675 ∧ 2*(p+i)+l+j-1 < 0.36095 ∧
    q+j < 0.6203 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem wide_density {p q i j u : ℝ} (hpq : p+q ≤ 1.0578)
    (ho : q ≤ p) (hq : 0.5 < q) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+i+q+j)/2+u+max 0 (u-0.25)/2) :
    u ≤ 0.26445 ∧ 0.03945 < i+j ∧ 0.019725 < max i j := by
  rw [max_def] at hs
  rw [max_def]
  split_ifs at * <;> refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.wide_spectral
#print axioms B33.wide_cut
#print axioms B33.wide_main
#print axioms B33.wide_trim
#print axioms B33.wide_inner
#print axioms B33.wide_extract
#print axioms B33.wide_windows
#print axioms B33.wide_lengths
#print axioms B33.wide_density
