import Mathlib

namespace B33

theorem barcdiv_step {q D C a b : ℤ} (hc : IsCoprime q D)
    (ha : q ∣ D*a-C) (hb : q ∣ D*b-C) : q ∣ a-b := by
  apply hc.dvd_of_dvd_mul_left
  convert dvd_sub ha hb using 1
  ring

theorem barcdiv_mod {q n D C a : ℤ} (ha : q*n ∣ D*a-C) :
    n ∣ D*a-C ∧ q ∣ D*a-C :=
  ⟨dvd_trans (dvd_mul_left n q) ha, dvd_trans (dvd_mul_right q n) ha⟩

theorem barcdiv_sparse (g h t m w v b z : ℤ)
    (he : g*h*t*w*v*z = 2*b*m*(v-w)) :
    v ∣ 2*b*m*w := by
  use 2*b*m-g*h*t*w*z
  linear_combination he

theorem barcdiv_peak (J L : ℝ) (hj : 0 < J) :
    J*(1+L/J) = L+J := by field_simp; ring

theorem barcdiv_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let t := 2*x+4*p-7*k
    t < -1.98 ∧ t+2*(11.9-l) < -0.17 ∧ t+2*(9-l) < -1.98 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.barcdiv_step
#print axioms B33.barcdiv_mod
#print axioms B33.barcdiv_sparse
#print axioms B33.barcdiv_peak
#print axioms B33.barcdiv_window
