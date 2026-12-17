import Mathlib

namespace B33

theorem bincrow_young (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    6*a*b^5 ≤ a^6+5*b^6 := by
  have he : a^6+5*b^6-6*a*b^5 =
      (a-b)^2*(a^4+2*a^3*b+3*a^2*b^2+4*a*b^3+5*b^4) := by ring
  have h : 0 ≤ (a-b)^2*(a^4+2*a^3*b+3*a^2*b^2+4*a*b^3+5*b^4) := by positivity
  linarith

theorem bincrow_schur (a b s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    2*a*b/(s*t) ≤ a^2/s^2 + b^2/t^2 := by
  field_simp
  nlinarith [sq_nonneg (a*t-b*s)]

theorem bincrow_cube (a r : ℝ) (h : |a| ≤ r) : |a|^3 ≤ r*a^2 := by
  calc
    |a|^3 = |a| * a^2 := by rw [pow_succ, sq_abs]; ring
    _ ≤ _ := by gcongr

theorem bincrow_cost (h k q : ℝ) (hh : 0 < h) (hk : 0 < k) (hq : 0 < q) :
    let w := h^2*k^2/q
    k/(w/h) = q/(h*k) ∧ h^2/w=q/k^2 := by
  dsimp
  constructor <;> field_simp

theorem bincrow_window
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
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    2*(b+x/2-k+15.5)+(b+x-d-k+7*15.5/6) < -0.7 := by
  dsimp
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

end B33

#print axioms B33.bincrow_young
#print axioms B33.bincrow_schur
#print axioms B33.bincrow_cube
#print axioms B33.bincrow_cost
#print axioms B33.bincrow_window
