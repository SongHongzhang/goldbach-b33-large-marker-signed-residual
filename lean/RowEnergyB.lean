import Mathlib

namespace B33

theorem browen_scale (R L K : ℝ) (hR : 0 < R) (hL : 0 < L) (hK : 0 < K) :
    R^2 * L^4/(K*(R*L^2)^2) = 1/K ∧
    K*L^4*R^2/(K*(R*L^2)^2) = 1 := by
  constructor <;> field_simp

theorem browen_row (z e l n : ℝ) (he : 0 ≤ e) (hl : 0 < l) (hn : 0 < n)
    (hz : z ≤ l) : z / (e + n*l) ≤ 1/n := by
  rw [div_le_div_iff₀ (by positivity) hn]
  nlinarith

theorem browen_average (a r : ℝ) :
    a^30*r = a^29*(a*r) := by ring

theorem browen_interp (x r : ℝ) :
    (x^30)^29 * r = (x^29)^30 * r ∧
    (x^15)^2 = x^30 := by constructor <;> ring

theorem browen_cost (s x a c g k : ℝ) (hs : s ≤ 5601/100)
    (hh : 8499999/100000 ≤ x) (hk : 37 < k)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let p := 2*s-x-8*a-6*c-2*g
    p-29/30*(p+97/100) < -35/1000 ∧
    p-29/30*k < -8 ∧ -(97:ℝ)/100+7/8 < -9/100 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.browen_scale
#print axioms B33.browen_row
#print axioms B33.browen_average
#print axioms B33.browen_interp
#print axioms B33.browen_cost
