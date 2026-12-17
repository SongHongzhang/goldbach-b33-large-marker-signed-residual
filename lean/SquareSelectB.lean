import Mathlib

namespace B33

theorem bsqsel_expand (x y a b : ℂ) :
    star (x+a)*(y+b)=star x*y+star x*b+star a*y+star a*b := by
  rw [star_add]
  ring

theorem bsqsel_avg {ι : Type*} (s : Finset ι) (f g : ι → ℂ)
    (x y : ℂ) (hf : ∑ i ∈ s, f i = 0) (hg : ∑ i ∈ s, g i = 0) :
    ∑ i ∈ s, (x+f i)*(y+g i)=s.card*(x*y)+∑ i ∈ s, f i*g i := by
  simp only [add_mul, mul_add, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
    hf,hg,zero_mul,mul_zero,add_zero,zero_add,Finset.sum_const,nsmul_eq_mul]
  ring

theorem bsqsel_grid (m x y a b : ℝ) (h : a ≤ m*x) (g : m*x < a+1)
    (r : b ≤ m*y) (s : m*y < b+1) :
    |m*(y-x)-(b-a)| < 1 := by
  rw [abs_lt]
  constructor <;> linarith

theorem bsqsel_cost (m p a b t : ℝ) (hm : 0 < m) (ha : 0 < a) (hb : 0 < b)
    (ht : 0 < t) :
    (m/(a*t))*(m/(b*t))*(p/m)=m*p/(a*b*t^2) := by field_simp

theorem bsqsel_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+299/10-k-4*l < -5/100 ∧ 2*p-(x-299/10) < -1 ∧
    2*p+299/10+4/100-k-4*l < -2/100 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bsqsel_expand
#print axioms B33.bsqsel_avg
#print axioms B33.bsqsel_grid
#print axioms B33.bsqsel_cost
#print axioms B33.bsqsel_range
