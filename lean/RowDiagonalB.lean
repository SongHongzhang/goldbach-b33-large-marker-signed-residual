import Mathlib

namespace B33

theorem bkdiag_pass (a b c : ℝ) (h : a ≤ b) (k : a ≤ c) :
    a ≤ (b+c)/2 := by linarith

theorem bkdiag_height (s t h : ℝ) :
    min (s-t) (s+t-h) ≤ s-h/2 := by
  linarith [min_le_left (s-t) (s+t-h),min_le_right (s-t) (s+t-h)]

theorem bkdiag_mom (a b : ℝ) :
    (a+b)^4 ≤ 8*(a^4+b^4) := by
  have h : (a+b)^2 ≤ 2*(a^2+b^2) := by nlinarith [sq_nonneg (a-b)]
  have H : ((a+b)^2)^2 ≤ (2*(a^2+b^2))^2 := by gcongr
  nlinarith [sq_nonneg (a^2-b^2)]

theorem bkdiag_scale (r k l : ℝ) (hr : 0 < r) (hk : 0 < k) (hl : 0 < l) :
    r*(r*k*l^8)/(k*(r*l^2)^2)^2 = 1/(k*r^2) ∧
    r^2*l^4/(k*(r*l^2)^2) = 1/k := by
  constructor <;> field_simp

theorem bkdiag_range (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let r := d+k-x
    let p := 2*s-x-8*a-6*c-2*g
    (p+7-k-97/100)/2 < -3 ∧
    p-k/2-r+(x+l-2*k-d/2)/8 < -17/100 ∧
    p-k/2-r+(d/2-4*l)/8 < -1 ∧
    (27:ℚ)-40/2-6+(85+11-2*40-51/2)/8 = -3/16 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bkdiag_pass
#print axioms B33.bkdiag_height
#print axioms B33.bkdiag_mom
#print axioms B33.bkdiag_scale
#print axioms B33.bkdiag_range
