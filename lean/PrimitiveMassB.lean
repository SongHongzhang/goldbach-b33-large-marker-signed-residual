import Mathlib

namespace B33

theorem bprimass_num (r s i u v j v' j' : ℤ)
    (hc : IsCoprime r s)
    (h : i*v*s-u*j*r = i*v'*s-u*j'*r) : r ∣ i*(v-v') := by
  apply hc.dvd_of_dvd_mul_left
  exact ⟨u*(j-j'), by linear_combination h⟩

theorem bprimass_den (r n m w p t : ℤ)
    (h : n*w=p*(m*r*t)) (hc : IsCoprime r n) : r ∣ w := by
  apply hc.dvd_of_dvd_mul_left
  rw [h]
  exact ⟨p*m*t, by ring⟩

theorem bprimass_div (r s i u v j m w p : ℤ)
    (h : (i*v*s-u*j*r)*w=p*(m*r*s)) (hc : IsCoprime r (v*s)) :
    r ∣ i*w := by
  apply hc.dvd_of_dvd_mul_left
  exact ⟨p*m*s+u*j*w, by linear_combination h⟩

theorem bprimass_scale (h v q k t : ℝ)
    (hh : 0 < h) (hv : 0 < v) (hq : 0 < q) (hk : 0 < k) (ht : 0 < t) :
    (h*v)/(k*(h^2*(k/t)^2/q)*t^2) = (q/k^3)*(v/h) ∧
    (v/h)*(1/(h*v)+v/(h*q)) = 1/h^2+(v/h)^2/q := by
  constructor
  · field_simp
  · field_simp

theorem bprimass_budget
    (s x y z a c g t : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (_ht : 0 ≤ t) (_ht' : t ≤ 11.4) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let w := (x-k+t)/2
    let e := 2*p+x-3*k
    w > 2*l+0.4 ∧ d+k/2 < x ∧ e < 19.02 ∧
    e+65.9-x < -0.07 ∧ e+65.9-2*d < -0.07 ∧
    e+65.9-2*d+(x-d-w)/2 < -0.07 ∧
    e-2*9.6 < -0.16 ∧ e-1.5*9.6+(x-2*d)/2 < -0.16 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bprimass_num
#print axioms B33.bprimass_den
#print axioms B33.bprimass_div
#print axioms B33.bprimass_scale
#print axioms B33.bprimass_budget
