import Mathlib

namespace B33

theorem bcolrat_roots {F : Type*} [Field F] (x y d : F)
    (h : 2*(x+d)^2-x^2=2*(y+d)^2-y^2) : x=y ∨ x= -4*d-y := by
  have a : (x-y)*(x-(-4*d-y))=0 := by linear_combination h
  simpa only [mul_eq_zero, sub_eq_zero] using a

theorem bcolrat_shared (g m t : ℝ) (hg : 0 < g) (hm : 0 < m) (ht : 0 < t) :
    (m/(g*t))^2*(g*t/m)=m/(g*t) := by field_simp

theorem bcolrat_cross (g h m t : ℝ) (hg : 0 < g) (hh : 0 < h) (hm : 0 < m) (ht : 0 < t) :
    (m/(g*t))*(m/(h*t))*(4*t^2/m)=4*m/(g*h) := by field_simp

theorem bcolrat_width (a b x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hu : x ≤ z) (hv : y ≤ z) (h : a+x=b+y) : |a-b| ≤ z := by
  rw [abs_le]
  constructor <;> linarith

theorem bcolrat_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+299/10+4/100-k-4*l < -2/100 ∧ 2*p+299/10+4/100-x < -9/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bcolrat_roots
#print axioms B33.bcolrat_shared
#print axioms B33.bcolrat_cross
#print axioms B33.bcolrat_width
#print axioms B33.bcolrat_range
