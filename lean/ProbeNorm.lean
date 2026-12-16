import Mathlib

namespace B33

open Filter Topology

theorem pn_sum (q : ℝ) : (2+2*q)/4+(2-2*q)/4=1 := by ring

theorem pn_values (u : ℝ) :
    (2*(u-1)-2)/4=(u-2)/2 ∧ (2*(u-1)+2)/4=u/2 := by
  constructor <;> ring

theorem pn_diag (d e a : ℝ) (he : |e| ≤ d*a/2) :
    d*a/2 ≤ d*a+e := by linarith [(abs_le.mp he).1]

theorem pn_cauchy (x y a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hx : a ≤ x) (hy : b ≤ y) : 0 < Real.sqrt (a*b) ∧
    Real.sqrt (a*b) ≤ Real.sqrt (x*y) := by
  constructor
  · positivity
  · exact Real.sqrt_le_sqrt (mul_le_mul hx hy hb.le (ha.le.trans hx))

theorem pn_growth (m : ℕ) (A : ℝ) (h : 0 < A) :
    Tendsto (fun t : ℝ => A*t^(m+1)) atTop atTop := by
  exact (tendsto_pow_atTop (show m+1 ≠ 0 by omega)).const_mul_atTop h

theorem pn_extract (a b c t : ℂ) (ht : t ≠ 0) :
    let w := fun z : ℂ => a+b/z+c/z^2
    t*(2*w t-2*w (2*t)) = b+3*c/(2*t) ∧
    t^2*(8*w t/3-8*w (2*t)+16*w (4*t)/3) = c := by
  dsimp
  constructor <;> field_simp <;> ring

theorem pn_shift (a t r z w : ℝ) : a*(t+r*z)*w = a*t*w+z*(a*r*w) := by ring

theorem pn_sep (a b m : ℝ) (ha : 0 < a) (hm : m ≤ |a-b|) :
    m/max a b ≤ |a-b|/max a b := by
  exact div_le_div_of_nonneg_right hm (le_trans ha.le (le_max_left a b))

theorem pn_gap :
    (85.0001:ℚ)+176.02-(41.7+3*10.9999)<187 := by norm_num

#print axioms pn_sum
#print axioms pn_values
#print axioms pn_diag
#print axioms pn_cauchy
#print axioms pn_growth
#print axioms pn_extract
#print axioms pn_shift
#print axioms pn_sep
#print axioms pn_gap
end B33
