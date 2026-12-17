import Mathlib

namespace B33

theorem bpairdiv_mods (M q v j D C z : ℤ) (hv : v ∣ M) (hj : j ∣ M)
    (hz : q*M ∣ D*z-C) : v ∣ D*z-C ∧ j ∣ D*z-C ∧ q ∣ D*z-C := by
  have a := dvd_trans (dvd_mul_left M q) hz
  exact ⟨dvd_trans hv a, dvd_trans hj a, dvd_trans (dvd_mul_right q M) hz⟩

theorem bpairdiv_sparse (t b w v z : ℤ)
    (hc : t*w*v*z = b*(v-w)) : v ∣ b*w := by
  exact ⟨b-t*w*z, by linear_combination hc⟩

theorem bpairdiv_shell (y : ℝ) (hy : 0 < y) :
    y*(1/y)^2 = 1/y := by field_simp

theorem bpairdiv_sum (x y L : ℝ)  :
    x^2 * (1/L^2 + 1/y) = (x/L)^2 + x^2/y := by
  ring

theorem bpairdiv_exps :
    (1:ℝ)/6+5/6=1 ∧ (1:ℝ)/2+1/6+1/3=1 ∧
    (1:ℝ)-2*5/6= -2/3 := by norm_num

theorem bpairdiv_window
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
    let u := d+3*k+2*l-p-x
    let f := (d+2*l)/6
    let j := 3*d/2+3*k-x
    ∀ r : ℝ, 23.5 ≤ r →
    let t := j-d-2*r
    let b := k+2*l-u+r
    b+t-2*l < -1.4 ∧ b+k/6+5*t/6-f-l < -0.29 ∧
    b+t/2-f < -0.89 := by
  dsimp
  intro r hr
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bpairdiv_mods
#print axioms B33.bpairdiv_sparse
#print axioms B33.bpairdiv_shell
#print axioms B33.bpairdiv_sum
#print axioms B33.bpairdiv_exps
#print axioms B33.bpairdiv_window
