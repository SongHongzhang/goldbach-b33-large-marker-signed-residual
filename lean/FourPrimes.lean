import Mathlib

namespace B33

theorem four_swap (p q s t : ℝ) :
    p*q - s*t = p*(q+t) - t*(p+s) := by ring

theorem four_direction {a y u : ℝ} (h : y ≤ a) :
    (max a y + y)/2 + u + max 0 (u-0.25)/2 ≤
      (max y a + a)/2 + u + max 0 (u-0.25)/2 := by
  rw [max_eq_left h, max_eq_right h]
  linarith

theorem four_budget {a y u v : ℝ} (ha : a ≤ 0.5859) (hy : y ≤ a)
    (hu : 0.23436 < u) (hv : v ≤ u)
    (hb : (a+y)/2+u+max 0 (u-0.25)/2 ≤ 0.82030) :
    let h := a+y-1
    h-u < -0.06256 ∧ 2*h-y+v ≤ -0.00790 ∧
    (max a y + y)/2+u+max 0 (u-0.25)/2-0.8203125 ≤ -0.0000125 := by
  dsimp
  rw [max_eq_left hy]
  refine ⟨?_,?_,?_⟩ <;> linarith [le_max_left (0:ℝ) (u-0.25)]

theorem four_cut {p q x i u : ℝ} (hp : p ≤ 0.5234) (hq : q ≤ p)
    (hx : x ≤ 1/16) (hi : i ≤ 1/16) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+x+q+i)/2+u+max 0 (u-0.25)/2) :
    0.2344 < u ∧ 0.0587 < x+i ∧ 0.02935 < max x i ∧
      1.89060 < p+2.5*q+x+i ∨
    0.2344 < u ∧ 0.0587 < x+i ∧ 0.02935 < max x i ∧
      1.64060 < p+2*q+x+i := by
  have hmax : 0.02935 < max x i := by
    rw [max_def] at hs
    split at hs <;> linarith [le_max_left x i, le_max_right x i]
  rw [max_def] at hs
  split at hs
  · left
    exact ⟨by linarith, by linarith, hmax, by linarith⟩
  · right
    exact ⟨by linarith, by linarith, hmax, by linarith⟩

theorem four_small {p q x i u : ℝ} (hp : p ≤ 0.51) (hq : q ≤ p)
    (hx : x ≤ 1/16) (hi : i ≤ 1/16) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+x+q+i)/2+u+max 0 (u-0.25)/2) :
    0.2478 < u ∧ 0.1056 < x+i ∧ 0.0431 < x ∧ 0.0431 < i := by
  rw [max_def] at hs
  split at hs <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem four_edge {p q x i u : ℝ} (hq : 0.5 ≤ q)
    (hx : x ≤ 1/16) (hi : i ≤ 1/16) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+x+q+i)/2+u+max 0 (u-0.25)/2) :
    1.76560 < p+2.5*q ∧ 1.89060 < p+2.5*q+x+i := by
  rw [max_def] at hs
  split at hs <;> constructor <;> linarith

end B33

#print axioms B33.four_swap
#print axioms B33.four_direction
#print axioms B33.four_budget
#print axioms B33.four_cut
#print axioms B33.four_small
#print axioms B33.four_edge
