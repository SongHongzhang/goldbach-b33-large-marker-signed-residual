import Mathlib

namespace B33

theorem bbinrot_step (q n a b t i : ℤ) (hq : 0 < q)
    (h : t*q ≤ n) (ha : a*q ≤ n*i)
    (hc : n*(i+1) < (b+1)*q) : a+t ≤ b := by
  by_contra! hn
  nlinarith [mul_nonneg (show 0 ≤ a+t-b-1 by omega) hq.le]

theorem bbinrot_card (p t g : ℝ) (hp : p ≠ 0) (ht : t ≠ 0) (hg : g ≠ 0) :
    (p^2/(t*g))*(g*t)=p^2 := by field_simp

theorem bbinrot_second (p t g c : ℝ) (hp : p ≠ 0) (ht : t ≠ 0) (hg : g ≠ 0) :
    (p^2/(t*g))^2/p^4*(p*c)*(p^2*t)=p^3*c/(g^2*t) := by field_simp

theorem bbinrot_size (x : ℝ) (hx : 8499999/100000 ≤ x) (hu : x ≤ 8500001/100000) :
    let p := x-299/10
    let t := 2*p-x
    25 < t ∧ t < p/2-2 ∧ p-t=299/10 := by
  dsimp
  constructor <;> repeat' first | constructor | linarith

end B33

#print axioms B33.bbinrot_step
#print axioms B33.bbinrot_card
#print axioms B33.bbinrot_second
#print axioms B33.bbinrot_size
