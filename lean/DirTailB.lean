import Mathlib

namespace B33

theorem bcoldir_moment (l s q k : ℝ)
    (hl : 0 < l) (hs : 0 < s) (hk : 0 < k) :
    (l^2/s)*(l*s*q*l*k^2)/(l^4*k^4)=q/k^2 := by field_simp

theorem bcoldir_rows (d m n : ℝ) (hm : 0 < m) (hn : 0 < n) :
    (m*n)^2 * d^2 * (1/m+1/n) = d^2*m*n*(m+n) := by field_simp; ring

theorem bcoldir_weight (x y : ℝ) (hx : 0 ≤ x) :
    x*y*(x+y) ≤ x*(2:ℝ) ↔ x=0 ∨ y*(x+y) ≤ 2 := by
  rw [mul_assoc]
  rcases hx.eq_or_lt with h | h
  · subst x
    simp
  · rw [mul_le_mul_iff_right₀ h, or_iff_right h.ne']

theorem bcoldir_mix (q k h d x : ℝ) (hk : 0 < k) (hh : 0 < h) (hx : 0 < x) :
    (d*x)^2*(q/(h*k^2*x^2))=d^2*q/(h*k^2) := by field_simp

theorem bcoldir_budget (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let t := d+3*k+2*l-x-p
    let n := d+2*l
    let f := 2*d+4*k+4*l-x
    3*(f-l)-2*n-6*t < -19/10 ∧
    2*f-n-4*t+x-d-2*k < -9/10 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bcoldir_moment
#print axioms B33.bcoldir_rows
#print axioms B33.bcoldir_weight
#print axioms B33.bcoldir_mix
#print axioms B33.bcoldir_budget
