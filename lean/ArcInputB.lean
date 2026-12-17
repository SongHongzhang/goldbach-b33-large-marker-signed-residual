import Mathlib

namespace B33

theorem barcin_union (p row rho both rest : ℝ) (hb : 0 ≤ both)
    (h : p = row + (rho - both) + rest) : p ≤ row+rho+rest := by
  linarith

theorem barcin_vector (x c n S P : ℝ) (hn : 0 ≤ n)
    (hs : 0 ≤ S) (h : x^2 ≤ c*S) (ht : c ≤ n) (he : S ≤ P) :
    x^2 ≤ n*P :=
  h.trans (mul_le_mul ht he hs hn)

theorem barcin_factors (T K L H U M : ℝ) (hl : 0 < L) (hh : 0 < H)
    (hu : 0 < U) :
    (K*M*T^2)*(H*K*L^4)/(H*L^2*U^2) = K^2*L^2*M*T^2/U^2 := by
  field_simp

theorem barcin_avg :
    (1:ℝ)/12+1/2 ≤ 1 ∧ (1:ℝ)/12+1/12+5/12 ≤ 1 ∧
    (1:ℝ)/12+1/4+1/12 ≤ 1 := by norm_num

theorem barcin_window
    (s x y z a c g r : ℝ) (_hr : r ≤ 23.5)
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
    let t := j-d-2*r
    let e := 2*k+2*l-2*u+2*r
    l/3+7.5 ≤ l+4.5 ∧
    (∀ o : ℝ, o ≤ max (l+4.5) (2*l-f+7.5) →
    e+o+t-2*l < -3.4 ∧ e+o+k/6+5*t/6-f-l < -0.87 ∧
    e+o+t/2-f < -1.04) := by
  dsimp
  constructor
  · linarith
  intro o ho
  rcases le_max_iff.mp ho with h | h <;>
    repeat' first | apply And.intro | linarith

theorem barcin_abs (a x y : ℝ) (ha : 0 ≤ a) :
    2*a*x*y ≤ a*x^2 + a*y^2 := by
  nlinarith [mul_nonneg ha (sq_nonneg (x-y))]

theorem barcin_charge (a n d p : ℝ) (hn : 0 < n) (hd : 0 < d)
    (hp : 0 < p) (ha : n*a/d ≤ p) : a/p ≤ d/n := by
  rw [div_le_iff₀ hd] at ha
  rw [div_le_div_iff₀ hp hn]
  nlinarith

end B33

#print axioms B33.barcin_union
#print axioms B33.barcin_vector
#print axioms B33.barcin_factors
#print axioms B33.barcin_avg
#print axioms B33.barcin_window
#print axioms B33.barcin_abs
#print axioms B33.barcin_charge
