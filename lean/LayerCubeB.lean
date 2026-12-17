import Mathlib

namespace B33

theorem blayercu_distinct (m d : ℝ) (hd : 0 ≤ d) (hm : 4*d ≤ m) :
    m^3 ≤ 4*(m*(m-d)*(m-2*d)) := by
  have h : 0 ≤ (m-4*d)*(3*m)+8*d^2 := by
    have : 0 ≤ m := by linarith
    exact add_nonneg (mul_nonneg (by linarith) (by linarith)) (by positivity)
  nlinarith [mul_nonneg (show 0 ≤ m by linarith) h]

theorem blayercu_row (s z x a : ℝ) (hs : 0 < s)
    (ha : 0 ≤ a) (hh : z ≤ s^2) (hz : x ≤ a*z/s) : x/s ≤ a := by
  rw [le_div_iff₀ hs] at hz
  rw [div_le_iff₀ hs]
  nlinarith [mul_le_mul_of_nonneg_left hh ha]

theorem blayercu_sign (a d : ℝ) (h : |a| ≤ d) : |a|^3 ≤ d*a^2 := by
  rw [pow_succ, sq_abs, mul_comm]
  exact mul_le_mul_of_nonneg_right h (sq_nonneg a)

theorem blayercu_scale (h k q t r : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hq : 0 < q) (ht : 0 < t) (hr : 0 < r) :
    let w := h^2*k^2/q
    t^2*(h*k/r)*(t*(h^2*(k/t)^3/q))/w^2 = q/(h*r) := by
  dsimp
  field_simp

theorem blayercu_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    let a0 := 3*b+2*x-d-3*k
    a0+3*18+(x-3*d/2-18)/2 < -0.6 ∧
    a0+2*18+1 < -12 := by
  dsimp
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

end B33

#print axioms B33.blayercu_distinct
#print axioms B33.blayercu_row
#print axioms B33.blayercu_sign
#print axioms B33.blayercu_scale
#print axioms B33.blayercu_window
