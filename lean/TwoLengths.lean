import Mathlib

namespace B33

theorem tl_parameters {s x u y : ℝ}
    (hr : x < 5/6) (hy : y = 1/2-3*x/5)
    (h : 1+2*x/5 < s+2*u) (hm : s+u ≤ 1)
    (hh : s+3*u ≤ 1+x) :
    0 < y ∧ 2*x/5 < u ∧ u < 3*x/5 ∧ x+y < s+u := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem tl_energy {s x u y e : ℝ}
    (hy : y = 1/2-3*x/5) (hp : 0 ≤ y)
    (hx : 2/3 ≤ x) (hu : 2*x/5 < u)
    (ht : 3*(s+u) ≤ 1+x+s/2+e/2)
    (he :
      (2/3 < s ∧ (e ≤ s+2*x-2*u ∨ e ≤ 3*s-u)) ∨
      (s ≤ 2/3 ∧ (e ≤ s+2*x+4*y-2*u ∨
        e ≤ 21*s/8+1/4+y-u ∨ e ≤ 4+5*s-8*(x+y)))) :
    s+2*u ≤ 1+2*x/5 := by
  rcases he with ⟨hs,h|h⟩|⟨hs,h|h|h⟩ <;> linarith

theorem tl_trace {s x u y e : ℝ}
    (hy : y = 1/2-3*x/5) (hp : 0 ≤ y)
    (ht : y+3*(s+u) ≤ max (1+s+2*(x+y)-u)
      (max (2+3*s/2) (1+x+y+s/2+e/2))) :
    s+2*u ≤ 1+2*x/5 ∨ 3*(s+u) ≤ 1+x+s/2+e/2 := by
  simp only [le_max_iff] at ht
  rcases ht with h|h|h
  · left; linarith
  · left; linarith
  · right; linarith

theorem tl_diagonal {l k x s a w : ℝ}
    (hl : 15/13 ≤ l) (hx : x ≤ 35*l/48) (hk : x+k ≤ l)
    (hw : w ≤ k) (hu : w ≤ 1/3)
    (hc : 7/24 < k → k ≤ 1/3 → w < k)
    (hs : l ≤ s+a+w) : x < s+a := by
  by_contra! h
  have ht : w < k := hc (by linarith) (by linarith)
  linarith

theorem tl_small {l x s a w : ℝ}
    (hl : 15/13 ≤ l) (hu : w ≤ 1/3)
    (hs : l ≤ s+a+w) (hv : s+2*w ≤ 1)
    (ha : s+2*a ≤ max 1 (2*x))
    (hp : s+a-(2/3-x) ≤ 2/3 ∨ s+2*(a-(2/3-x)) ≤ 1+4/15) :
    False := by
  rcases le_max_iff.mp ha with h|h
  · linarith
  rcases hp with h'|h' <;> linarith

theorem tl_long {l x s a w k : ℝ}
    (hl : 15/13 ≤ l) (hx : x ≤ 35*l/48) (hx' : 5/6 ≤ x)
    (hk : x+k ≤ l) (hs : l ≤ s+a+w) (hm : s+a ≤ 1)
    (hv : s+3*w ≤ max 1 (3*k)) (ha : s+2*a ≤ 1/2+x) :
    False := by
  rcases le_max_iff.mp hv with h|h <;> linarith

theorem tl_middle {l x s a w k : ℝ}
    (hl : 15/13 ≤ l) (hx : x ≤ 5/6)
    (hk : x+k ≤ l) (hs : l ≤ s+a+w) (hm : s+a ≤ 1)
    (hv : s+3*w ≤ max 1 (3*k)) (hf : s+2*w ≤ 1)
    (ha : s+2*a ≤ 1+2*x/5) :
    l = 15/13 ∧ x = 10/13 ∧ k = 5/13 ∧ s = 9/13 ∧ a = 4/13 ∧ w = 2/13 := by
  have ht : 5*(l-1) ≤ x := by linarith
  have hw : l-1 ≤ w := by linarith
  rcases le_max_iff.mp hv with h|h
  · linarith
  have hx' : x ≤ 10/13 := by linarith
  have he : l = 15/13 := by linarith
  have he' : x = 10/13 := by linarith
  refine ⟨he,he',?_,?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.tl_parameters
#print axioms B33.tl_energy
#print axioms B33.tl_trace
#print axioms B33.tl_diagonal
#print axioms B33.tl_small
#print axioms B33.tl_long
#print axioms B33.tl_middle
