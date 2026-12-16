import Mathlib

namespace B33

/-- The three nontrivial sums after the common logarithms are removed. -/
theorem triple_accounts (v x y z : ℝ) :
    (v+z)+(v+y)-(v+y+z) = v ∧
    (v+x)+(v+y)+(v+z)-(v+y+z)-(v+x+z) = v-z ∧
    (v+x)+(v+y)+(v+z)-(v+y+z)-(v+x+z)-(v+x+y) = -(x+y+z) := by
  constructor
  · ring
  constructor <;> ring

theorem complement_cost {a x y z : ℝ} (ha : 0 ≤ a) :
    0 ≤ -(x+y+z) + (a+x+y+z) := by linarith

theorem missed_cells {a p q r s t B n : ℕ}
    (hm : a*p*q*r*s*t ≤ n) (hn : n < (B+1)^3)
    (har : B < a*r) (hpq : p ≤ q) (hrs : r < s) (hst : s < t) :
    p*r ≤ B ∧ p*s ≤ B := by
  have hs : p*s ≤ B := by
    by_contra! h
    have hq := h.trans_le (Nat.mul_le_mul hpq hst.le)
    have bad : (B+1)^3 ≤ a*p*q*r*s*t := calc
      _ = (B+1)*(B+1)*(B+1) := by ring
      _ ≤ (a*r)*(p*s)*(q*t) := Nat.mul_le_mul (Nat.mul_le_mul har h) hq
      _ = _ := by ring
    exact (not_le.mpr hn) (bad.trans hm)
  exact ⟨(Nat.mul_le_mul_left _ hrs.le).trans hs,hs⟩

theorem rough_lengths {e a r s t p q : ℝ}
    (he : 0 < e) (ha : 1/3 - e ≤ a+r)
    (hr : r ≤ s) (hs : s ≤ t)
    (hm : a+r+s+t ≤ 1/2+e)
    (hpr : 1/2-e ≤ p+r+s+t) (hpq : p ≤ q)
    (hv : p+q ≤ 1/2+e) :
    1/4-2*e ≤ a ∧ r+s+t ≤ 1/4+3*e ∧
    1/4-4*e ≤ p ∧ q ≤ 1/4+5*e ∧
    1/12-4*e ≤ r ∧ t ≤ 1/12+7*e := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem rough_boundary :
    (0.62 : ℝ)-6*0.63+4*0.535+0.56 = -0.46 ∧
    (0.27 : ℝ) + 0.075 + 0.076 + 0.079 = 1/2 ∧
    (0.095 : ℝ) * 4 + 0.18 + 0.44 = 1 := by norm_num

#print axioms triple_accounts
#print axioms complement_cost
#print axioms missed_cells
#print axioms rough_lengths
#print axioms rough_boundary
end B33
