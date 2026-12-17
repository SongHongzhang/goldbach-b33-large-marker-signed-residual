import Mathlib

namespace B33

theorem bjfiber_output {ι : Type*} [Fintype ι] (a x : ι → ℝ) (t : ℝ)
    (ha : ∀ i, (a i)^2 ≤ t) :
    ∑ i, (a i * x i)^2 ≤ t * ∑ i, (x i)^2 := by
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_right (ha i) (sq_nonneg _)

theorem bjfiber_input (h p d u n : ℝ) (hp : 0 < p) (hh : 0 < h)
    (h0 : h*u*n ≤ d*p) : n*u/p ≤ d/h := by
  rw [div_le_div_iff₀ hp hh]
  linarith

theorem bjfiber_holder : (1:ℝ)/12+1/2 < 1 ∧ 24-(5:ℝ)*12/6 = 14 := by norm_num

theorem bjfiber_window0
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
    let _j := 3*d/2+3*k-x
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    β+(k+14) < -27.09 := by
  dsimp
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem bjfiber_window1
    (s x y z a c g r : ℝ)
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
    let _j := 3*d/2+3*k-x
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    12 ≤ r → r ≤ 20.5 → β+(k+r+(d-2*r)/6) < -27.09 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem bjfiber_window2
    (s x y z a c g r : ℝ)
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
    let _j := 3*d/2+3*k-x
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    12 ≤ r → r ≤ 20.5 → β+(k+r+((_j-r)/2-k)/6) < -27.09 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem bjfiber_window3
    (s x y z a c g r : ℝ)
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
    let j := 3*d/2+3*k-x
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    20.5 ≤ r → r ≤ k → β+(j-d+(d-2*r)/6) < -27.09 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem bjfiber_window4
    (s x y z a c g r : ℝ)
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
    let j := 3*d/2+3*k-x
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    20.5 ≤ r → r ≤ k → β+(j-d+(d-(j-r)/2)/6) < -27.09 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

end B33

#print axioms B33.bjfiber_output
#print axioms B33.bjfiber_input
#print axioms B33.bjfiber_holder
#print axioms B33.bjfiber_window0
#print axioms B33.bjfiber_window1
#print axioms B33.bjfiber_window2
#print axioms B33.bjfiber_window3
#print axioms B33.bjfiber_window4
