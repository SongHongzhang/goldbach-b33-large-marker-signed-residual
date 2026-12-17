import Mathlib

namespace B33

theorem bmodfrac_factor {F : Type*} [Field F] (x y p r : F)
    (h : x*y=p*y+r*x) : (x-p)*(y-r) = p*r := by
  linear_combination h

theorem bmodfrac_shift (d x y a b c z q : ℤ)
    (h : d*x*y+a*y+b*x+c=z*q) :
    (d*x+a)*(d*y+b)=a*b-d*c+d*z*q := by
  linear_combination d*h

theorem bmodfrac_both (m n t u : ℤ) (hc : IsCoprime m n)
    (hm : m ∣ t-u) (hn : n ∣ t-u) : m*n ∣ t-u :=
  hc.mul_dvd hm hn

theorem bmodfrac_zero (m n t e : ℤ) (he : e^2 = 1) :
    n^2*(-e*m^2*t) + e*m^2*(n^2*t) = 0 ∧
    -e*(-e*m^2*t) = m^2*t := by
  constructor
  · ring
  · linear_combination (m^2*t)*he

theorem bmodfrac_window0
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
    let v := β+(k+14)
    v+(4*(k-l)-x)/3 < -16.74 ∧ v+k-4*l < -20 := by
  dsimp
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

theorem bmodfrac_window1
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
    12 ≤ r → r ≤ 20.5 → let v := β+(k+r+(d-2*r)/6)
    v+(4*(k-l)-x)/3 < -16.74 ∧ v+k-4*l < -20 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

theorem bmodfrac_window2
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
    12 ≤ r → r ≤ 20.5 → let v := β+(k+r+((_j-r)/2-k)/6)
    v+(4*(k-l)-x)/3 < -16.74 ∧ v+k-4*l < -20 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

theorem bmodfrac_window3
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
    20.5 ≤ r → r ≤ k → let v := β+(j-d+(d-2*r)/6)
    v+(4*(k-l)-x)/3 < -16.74 ∧ v+k-4*l < -20 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

theorem bmodfrac_window4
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
    20.5 ≤ r → r ≤ k → let v := β+(j-d+(d-(j-r)/2)/6)
    v+(4*(k-l)-x)/3 < -16.74 ∧ v+k-4*l < -20 := by
  dsimp
  intro hr hu
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

end B33

#print axioms B33.bmodfrac_factor
#print axioms B33.bmodfrac_shift
#print axioms B33.bmodfrac_both
#print axioms B33.bmodfrac_zero
#print axioms B33.bmodfrac_window0
#print axioms B33.bmodfrac_window1
#print axioms B33.bmodfrac_window2
#print axioms B33.bmodfrac_window3
#print axioms B33.bmodfrac_window4
