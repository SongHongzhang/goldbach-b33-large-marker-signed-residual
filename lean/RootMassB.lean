import Mathlib

namespace B33

theorem brootms_split (n : ℝ) : n^2=n+n*(n-1) := by ring

theorem brootms_pair (a b : ℝ) : 2*a*b ≤ a^2+b^2 := by nlinarith [sq_nonneg (a-b)]

theorem brootms_remove (a b u v j : ℝ) (h : |a| ≤ j*u) (g : |b| ≤ j*v) :
    |a-b| ≤ j*(u+v) := by
  rw [mul_add]
  exact (abs_sub a b).trans (add_le_add h g)

theorem brootms_norm (k l r j v : ℝ) (hk : k ≠ 0) (hl : l ≠ 0) (hr : r ≠ 0) :
    j*(r^2*k*l^4)*v/(k^2*r^2*l^8)=j*v/(k*l^4) := by field_simp

theorem brootms_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+299/10-k-4*l < -5/100 ∧ 2*p+299/10-x < -1 ∧
    2*p+299/10-2*k-4*l < -40 ∧ k+4*l-x < -9/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.brootms_split
#print axioms B33.brootms_pair
#print axioms B33.brootms_remove
#print axioms B33.brootms_norm
#print axioms B33.brootms_range
