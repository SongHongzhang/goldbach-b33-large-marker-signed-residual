import Mathlib

namespace B33

theorem moving_region {p q i j : ℝ} (hq : 0.507 < q) (hp : q < p)
    (hs : p+q ≤ 1.0778) (hg : 3*p+5*q ≤ 4.2494)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) :
    let h := p+i+q+j-1
    p < 0.5708 ∧ q < 0.531175 ∧ h ≤ 0.2028 ∧
    p+i-(q+j) ≥ 4*h-0.7494 ∧ 2*h-min (p+i) (q+j) < -0.16 := by
  dsimp
  rw [min_def]
  split_ifs <;> refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem moving_spectrum {h u : ℝ} (hh : h ≤ 0.2028) (hu : u ≤ 17/64) :
    let E := (1+h)/2+u+max 0 (u-1/4)/2-0.8203125
    E-h/2 ≤ -3/64 ∧ E+h-u ≤ -0.0083 ∧ E-25*h/64 ≤ -0.024 ∧
    (h-1)/2+1.5*u+max 0 (0.25-u) ≤ -0.0001625 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem moving_fill {h l i j loss : ℝ}
    (hl : l ≤ max 0.24995 (h+0.06255)) (he : h+0.0003 ≤ l+i+j)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (ha : 0 ≤ loss) (hb : loss ≤ 0.00002) :
    let v := if h+0.00005 ≤ l then l else
      if h+0.00005 ≤ l+i then l+i else l+i+j
    h+0.00003 ≤ v-loss ∧ v-loss ≤ max 0.24995 (h+0.06255) := by
  dsimp
  simp only [max_def] at *
  split_ifs at * <;> constructor <;> linarith

theorem moving_cost {h u v : ℝ} (hv : 4*h-0.7494 ≤ v) (hn : 0 ≤ v)
    (hu : u ≤ max 0.24995 (h+0.06255)) :
    2*u-0.5-v/2+max 0 (0.25-u) ≤ -0.00005 := by
  simp only [max_def] at *
  split_ifs at * <;> linarith

theorem moving_single {p i j l b w : ℝ}
    (hp : p ≤ 0.5708) (hi : i ≤ 1/16) (hj : j ≤ 1/16)
    (hl : l+b < 0.0781) (hb : 0 ≤ b) (hw : p-w ≤ (p+b)/2) :
    p+i-w+l+j < 0.4885 ∧ 2*(p+i)+l+j-1 < 0.408 := by
  constructor <;> linarith

theorem moving_double {p q h : ℝ} (hs : p+q ≤ 1.0778) (hh : h ≤ 0.2028) :
    let t := max 0.24995 (h+0.06255)
    t ≤ 17/64 ∧ p+q-4*t < 0.0781 ∧ 0.0781 < t-0.1 := by
  dsimp
  rw [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem moving_restore {h u v : ℝ} (hv : 4*h-0.7494 ≤ v) (hn : 0 ≤ v)
    (hu : v < 0.00008+2*(u-0.25)+2*max 0 (u-0.25)) :
    max 0.24995 (h+0.06255) < u ∧ 0.24996 < u := by
  simp only [max_def] at *
  split_ifs at * <;> constructor <;> linarith

theorem moving_density {p q i j u : ℝ}
    (hs : p+q ≤ 1.0778) (hq : q < 0.531175) (hu : u ≤ q/2)
    (he : 0.82030 < (p+q+i+j)/2+u+max 0 (u-1/4)/2) :
    0.016 < i+j ∧ 0.008 < max i j := by
  simp only [max_def] at *
  split_ifs at * <;> constructor <;> linarith

end B33

#print axioms B33.moving_region
#print axioms B33.moving_spectrum
#print axioms B33.moving_fill
#print axioms B33.moving_cost
#print axioms B33.moving_single
#print axioms B33.moving_double
#print axioms B33.moving_restore
#print axioms B33.moving_density
