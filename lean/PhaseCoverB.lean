import Mathlib

namespace B33

theorem bphcover_lift (m p x b i u a j v : ℝ)
    (_hp : 1 ≤ p) (ha : 0 ≤ a) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (ht : u+a+v ≤ 2*p) (e : m*x+b=i*p+u+a+v+j*m) :
    0 ≤ m*x+b-i*p-j*m ∧ m*x+b-i*p-j*m ≤ 2*p := by constructor <;> linarith

theorem bphcover_square (x y : ℝ) : (x+y)^2 ≤ 2*(x^2+y^2) := by nlinarith [sq_nonneg (x-y)]

theorem bphcover_pair (x a b : ℝ) :
    2*a*b+2*(x-a)^2+2*(x-b)^2-x^2=(x-a-b)^2+(x-a)^2+(x-b)^2 := by ring

theorem bphcover_cost (p d n v : ℝ) (hp : p ≠ 0) (hn : n ≠ 0) :
    (d/p)^2*p*n*v/n^2=d^2*v/(p*n) := by field_simp

theorem bphcover_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p-(x-299/10) < -1 ∧ 2*p+3*(299/10)-x-k-4*l < -25 ∧
    2*p-2*(271/10) < -15/100 ∧ 2*p+299/10-k-4*l < -5/100 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bphcover_lift
#print axioms B33.bphcover_square
#print axioms B33.bphcover_pair
#print axioms B33.bphcover_cost
#print axioms B33.bphcover_range
