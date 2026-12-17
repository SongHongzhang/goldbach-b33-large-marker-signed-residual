import Mathlib

namespace B33

theorem blabelmix_eval {F : Type*} [Field F] (m n k w l t : F)
    (hm : m ≠ 0) (hn : n ≠ 0) (hl : l ≠ 0) (hk : k ≠ 0) (hw : w ≠ 0) :
    n / (m*l) / k + t/(l^2*w)/(n/(m*l)) =
    (n^2/k + t*m^2/w)/(m*n*l) := by
  field_simp

theorem blabelmix_pair {F : Type*} [Field F] (x a b : F) (hx : x ≠ 0) :
    (a*x+b/x)*(a*x-b/x) = (a*x)^2 - (b/x)^2 ∧
    (a*x-b/x)/x = a-b/x^2 := by
  constructor
  · ring
  · field_simp

theorem blabelmix_div (d k w a b z q : ℤ) (h : d*k*w-a*w-b*k=z*q) :
    (d*k-a)*(d*w-b)=a*b+d*z*q := by
  linear_combination d*h

theorem blabelmix_height
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let _p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let j := 3*d/2+3*k-x
    2*l+k < x ∧ (4*k-x)/3 < 25.02 ∧ j-d-k < 20.52 ∧
    d-24 < 30 ∧ (j-12)/2-k < 30 ∧ d-(j-k)/2 < 30 := by
  dsimp
  repeat' first | apply And.intro | linarith

theorem blabelmix_zero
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
    let β := 2*x+2*p-2*d-5*k+max (-5*l/3) (-(d+2*l)/6)
    β+k+25.52+(k-2*l) < -4 ∧ 25.02+(2:ℝ)-27.09 < -0.06 := by
  dsimp
  rcases le_total (-5*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

end B33

#print axioms B33.blabelmix_eval
#print axioms B33.blabelmix_pair
#print axioms B33.blabelmix_div
#print axioms B33.blabelmix_height
#print axioms B33.blabelmix_zero
