import Mathlib

namespace B33

theorem bspcol_prob (p : ℝ) (hP : p ≤ 1) :
    p*(1-p)^2+(1-p)*(-p)^2 ≤ p ∧
    p*(1-p)^3+(1-p)*(-p)^3 ≤ p := by
  constructor
  · nlinarith [sq_nonneg p]
  · nlinarith [mul_nonneg (sq_nonneg p) (show 0 ≤ 3-2*p by linarith)]

theorem bspcol_mixed (p a b c : ℝ) (hp : 0 ≤ p) (hb : 0 ≤ b) (ha1 : 0 ≤ a) (h : c^2 ≤ a*b) :
    2*p^2*c ≤ p^3*a+p*b := by
  by_cases ha : 0 < a
  · apply le_of_mul_le_mul_left _ ha
    nlinarith [mul_nonneg hp (sq_nonneg (p*a-c)),mul_le_mul_of_nonneg_left h hp]
  · by_cases ha0 : a=0
    · subst a
      simp only [zero_mul] at h
      have h0 : c=0 := by nlinarith
      subst c
      simpa using mul_nonneg hp hb
    · exact (ha0 (le_antisymm (le_of_not_gt ha) ha1)).elim

theorem bspcol_near (x e : ℝ) (hx : 0 ≤ x) (he : 0 ≤ e) (h : 32*e ≤ x) :
    (x+e)^6-x^6 ≤ x^6/2 ∧ (x+e)^3-x^3 ≤ x^3/2 := by
  have hi : x+e ≤ 33*x/32 := by linarith
  constructor
  · have hv : (x+e)^6 ≤ (33*x/32)^6 := by gcongr
    linarith [show 0 ≤ x^6 by positivity]
  · have hv : (x+e)^3 ≤ (33*x/32)^3 := by gcongr
    linarith [show 0 ≤ x^3 by positivity]

theorem bspcol_budget (k p r : ℝ) (hk : p-5*k/6 < -6)
    (hR : r ≤ 1/5) :
    -(11:ℝ)/100+r/2 ≤ -1/100 ∧ p-5*(k-r)/6 < -5 := by
  constructor <;> linarith

end B33

#print axioms B33.bspcol_prob
#print axioms B33.bspcol_mixed
#print axioms B33.bspcol_near
#print axioms B33.bspcol_budget
