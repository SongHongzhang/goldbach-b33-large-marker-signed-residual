import Mathlib

namespace B33

theorem bopprod_mix (x y a b : ℝ) (hx : 0 ≤ x) (hs : x ≤ a) (ht : x ≤ b) :
    x^3 ≤ a*b^2 ∧ (x+y)^2 ≤ 2*x^2+2*y^2 := by
  constructor
  · calc
      x^3 = x*x^2 := by ring
      _ ≤ _ := by
        gcongr
        linarith
  · nlinarith [sq_nonneg (x-y)]

theorem bopprod_holder :
    (1:ℝ)/6+1/2+1/3=1 ∧ (1:ℝ)/6+1/2 ≤ 1 ∧ 5*(0.25:ℝ)=1.25 := by norm_num

theorem bopprod_small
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
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    let α := b+x-d-2*k
    let j := 3*d/2+3*k-x
    r ≤ 20.5 →
    α+k+r+(d-2*r)/6 < -0.03 ∧ α+k+r+((j-r)/2-k)/6 < -0.03 := by
  dsimp
  intro hr
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

theorem bopprod_mid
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
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    let α := b+x-d-2*k
    let j := 3*d/2+3*k-x
    20.5 ≤ r → r ≤ 30.5 →
    α+j-d+(d-2*r)/6 < -0.03 ∧ α+j-d+(d-(j-r)/2)/6 < -0.03 := by
  dsimp
  intro hr hu
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

theorem bopprod_high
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
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    let α := b+x-d-2*k
    let j := 3*d/2+3*k-x
    30.5 ≤ r → r ≤ k →
    let δ := d-(j-r)/2
    let v0 := α+j-d+δ/6
    let e0 := α/2+j-d-r+1/8+δ/12
    d-2*r ≤ δ ∧ v0-1.25 < -0.03 ∧ v0+4*e0 < -0.09 := by
  dsimp
  intro hr hu
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bopprod_mix
#print axioms B33.bopprod_holder
#print axioms B33.bopprod_small
#print axioms B33.bopprod_mid
#print axioms B33.bopprod_high
