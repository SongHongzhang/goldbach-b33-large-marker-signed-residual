import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bdirpair_weight (j v : ℝ) (hv : 0 ≤ v) (hj : v ≤ j/2) :
    1 ≤ 2*(1-v/j) ∨ j=0 := by
  by_cases h : j = 0
  · exact Or.inr h
  left
  have hp : 0 < j := by rcases lt_or_gt_of_ne h with h'|h' <;> linarith
  have hq : v/j ≤ 1/2 := (div_le_iff₀ hp).mpr (by linarith)
  linarith

theorem bdirpair_rational (a b k w : ℤ) (h : b*(w-k)=a*k*w) :
    (a*k-b)*(a*w+b) = -(b^2) := by
  calc
    _ = -(b^2) + a*(a*k*w-b*(w-k)) := by ring
    _ = _ := by rw [h]; ring

theorem bdirpair_norm (q l h k d : ℝ) (hq : q ≠ 0) (hl : l ≠ 0)
    (hh : h ≠ 0) (hk : k ≠ 0) :
    q*l*(h/l)*(k*d+k^4/(q*l))/(h*k^2)^2 =
    q*d/(h*k^3)+1/(h*l) := by field_simp

theorem bdirpair_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    d+l < x-19 ∧ p+23.9-k-l < -0.089 ∧
    p+(x+23.9-d-3*k)/2 < -4 ∧ p-(d+l)/2 < -3.9 ∧
    p-k < -12.98 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdirpair_weight
#print axioms B33.bdirpair_rational
#print axioms B33.bdirpair_norm
#print axioms B33.bdirpair_window
