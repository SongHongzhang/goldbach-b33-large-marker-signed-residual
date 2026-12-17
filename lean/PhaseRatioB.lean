import Mathlib

namespace B33

theorem bphrat_cut (k b c d u v r s : ℤ) (hr : IsCoprime r s)
    (hw : r ∣ k*b*u*s*(d*u*r-c*v*s)) : r ∣ k*b*u*c*v := by
  have h : r ∣ s^2*(k*b*u*c*v) := by
    obtain ⟨j,hj⟩ := hw
    refine ⟨k*b*u*s*d*u-j, ?_⟩
    linear_combination -hj
  exact (show IsCoprime r (s^2) from hr.pow_right).dvd_of_dvd_mul_left h

theorem bphrat_line (k a b c d u v r s : ℤ) (hr : IsCoprime r s)
    (hw : a*u*r-b*v*s ∣ k*b*u*s*(d*u*r-c*v*s)) :
    a*u*r-b*v*s ∣ k*b*u*(b*d-a*c)*v*(a*u)^2 := by
  let m := a*u*r-b*v*s
  let t := k*b*u*(b*d-a*c)*v
  have ha : m ∣ t*s^2 := by
    obtain ⟨j,hj⟩ := hw
    refine ⟨a*j-k*b*u*s*d, ?_⟩
    dsimp [m,t]
    linear_combination a*hj
  obtain ⟨i,j,h⟩ := hr
  let z := i*b*v+j*a*u
  have ht : a*u = i*m+z*s := by
    dsimp [m,z]
    linear_combination -a*u*h
  obtain ⟨e,he⟩ := ha
  refine ⟨t*i*(a*u+z*s)+z^2*e, ?_⟩
  linear_combination t*(a*u+z*s)*ht + z^2*he

theorem bphrat_split (c d x z k w : ℚ) (h : c*d=1) :
    (x-c*z)*w*x*z+k*(z-d*x)=(z-d*x)*(k-c*w*x*z) := by
  linear_combination -w*x^2*z*h

theorem bphrat_range (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+268/10-d-30 < -14/100 ∧ 2*p+268/10-2*k-4*l < -43 ∧
    2*p-k-4*l < -29 ∧ 2*p+268/10-2*k-2*l < -21 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bphrat_cut
#print axioms B33.bphrat_line
#print axioms B33.bphrat_split
#print axioms B33.bphrat_range
