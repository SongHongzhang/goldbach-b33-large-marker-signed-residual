import Mathlib

namespace B33

theorem bdirpop_det (p a b x y i j m : ℤ) (h : b=a*x+p*i) (g : y=a*j+p*m) :
    p ∣ b*j-x*y := by
  refine ⟨i*j-x*m, ?_⟩
  linear_combination j*h-x*g

theorem bdirpop_sep (p a b x y : ℤ) (h : p ∣ a*y-b*x)
    (hn : a*y-b*x ≠ 0) : |p| ≤ |a*y-b*x| := by
  exact Int.le_of_dvd (abs_pos.mpr hn) (by simpa using h)

theorem bdirpop_charge (u c r : ℝ) (hu : 1 ≤ u) (hc : 0 ≤ c) :
    c+r ≤ u*c+r := by nlinarith

theorem bdirpop_scale (h q k l j v : ℝ) (hh : h ≠ 0) (hq : q ≠ 0)
    (hk : k ≠ 0) (hl : l ≠ 0) :
    j*l^8*k^4*(h^2/q)/q^2*v/(k^4*h^2*l^8/q^2)=j*v/q := by field_simp

theorem bdirpop_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hr : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+309/10-x < -5/100 ∧ 2*p+309/10-2*k-4*l < -39 ∧
    2*p+299/10-k-4*l < -5/100 ∧ 2*p-k-4*l < -29 ∧ 2*d > x := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bdirpop_det
#print axioms B33.bdirpop_sep
#print axioms B33.bdirpop_charge
#print axioms B33.bdirpop_scale
#print axioms B33.bdirpop_range
