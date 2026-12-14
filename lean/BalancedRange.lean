import Mathlib

namespace B33

/-- In all inequalities, lengths are measured by logarithms to base n.
    Here d is the logarithm of x^δ, not δ. -/
theorem maynard_ranges {q j x a : ℝ} (hq : q ≤ 438/1000)
    (hj : j ≤ 1/16) (hx : 999/1000 ≤ x)
    (ha : 440/1000 ≤ a) (ha' : a ≤ 560/1000) :
    let d := q+j-x/2
    7*q+12*j ≤ 4*x - 18/100 ∧
    q+2*d ≤ a ∧ a ≤ x-q-1/1000 ∧
    58/1000 ≤ j-4*d ∧ 15/100 ≤ q/2-2*d := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem switch_budget {p d j q f u v : ℝ} (hp : p ≤ 59/100)
    (hd : d ≤ 1/2000) (hj : j ≤ 1/16) (hq : q ≤ 438/1000)
    (hf : f ≤ 32/1000) (huv : q = u+v)
    (hv : 32/1000 ≤ v) (hvu : v ≤ u) :
    let h := p + q + d + j - 1
    3/2*(p+d)+j+f-1 ≤ -19/1000 ∧ p+u-1 ≤ -4/1000 ∧
    2*h-u ≤ -3/100 ∧ 2*h + u/2 + v + j - p ≤ -16/1000 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem force_large_pair {k t : ℝ} (hk : 1/3 - 1/2000 < k)
    (ht : 113/1000 < t) (he : ¬ (441/1000 ≤ k+t ∧ k+t ≤ 559/1000)) :
    559/1000 < k+t := by
  by_contra! h
  exact he ⟨by linarith, h⟩

theorem four_impossible {k a b c d : ℝ}
    (hk : k ≤ 41/100) (ha : 559/1000 < k+a) (hb : 559/1000 < k+b)
    (hc : 559/1000 < k+c) (hd : 559/1000 < k+d) :
    1 < k+a+b+c+d := by
  linarith

theorem three_remain {k a b c : ℝ}
    (hk : k ≤ 41/100) (ha : 559/1000 < k+a) (hb : 559/1000 < k+b)
    (hc : 559/1000 < k+c) (hs : k+a+b+c ≤ 1) :
    677/2000 < k ∧ 149/1000 < a ∧ a < 292/1000 ∧ b+c < 441/1000 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.maynard_ranges
#print axioms B33.switch_budget
#print axioms B33.force_large_pair
#print axioms B33.four_impossible
#print axioms B33.three_remain
