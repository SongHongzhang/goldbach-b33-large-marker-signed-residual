import Mathlib

namespace B33

theorem bcycscale_split (x y d w : ℝ)
    (hx : 0 < x) (hy : 0 < y) (hd : 0 ≤ d) (hw : 0 ≤ w) :
    x*y*d/((x+d)*(y+w)) ≤ x := by
  rw [div_le_iff₀ (by positivity)]
  nlinarith [mul_nonneg (sq_nonneg x) hy.le,
    mul_nonneg (sq_nonneg x) hw, mul_nonneg (mul_nonneg hx.le hd) hw]

theorem bcycscale_four (x : ℝ) : x^4 ≤ 1 + x^6 := by
  nlinarith [mul_nonneg (sq_nonneg (x^2-1)) (show 0 ≤ x^2+1 by positivity),
    sq_nonneg (x^2-1)]

theorem bcycscale_avg (x y : ℝ) :
    2*x*y ≤ 1+x^6+y^2 := by
  nlinarith [sq_nonneg (x-y), mul_nonneg (sq_nonneg (x^2-1))
    (show 0 ≤ x^2+1 by positivity), sq_nonneg (x^2-1)]

theorem bcycscale_ratio (H D B G U : ℝ)
    (hh : 0 < H) (hu : 0 < U) :
    H*(B*D*G^2/H)^4/U^8 = H*(B*D/(H*U^2))^4*G^8 := by
  field_simp

theorem bcycscale_budget (v l d : ℝ) (hv : v-4*l < -30)
    (hl : l ≤ 11) (hd : d ≤ 53.701) (ht : v-(d+2*l)/3 < -16.29) :
    v-4*l+l/2 < -24.5 ∧
    d+4*(v-4*l+l/2) < -44 ∧
    d+4*(v-(d+2*l)/3) < -11.45 := by
  constructor
  · linarith only [hl,hv]
  constructor <;> linarith

theorem bcycscale_short (x d k : ℝ) (hx : x ≤ 85.00001)
    (hd : d ≤ 53.701) (hk : 37.299 ≤ k) :
    d-4*16.29+2*(x-3*d/2)/3 < -8.49 ∧
    d-4*16.29+2*(x+11.4-d-k)/3 < -7.8 := by
  constructor <;> linarith

end B33

#print axioms B33.bcycscale_split
#print axioms B33.bcycscale_four
#print axioms B33.bcycscale_avg
#print axioms B33.bcycscale_ratio
#print axioms B33.bcycscale_budget
#print axioms B33.bcycscale_short
