import Mathlib

namespace B33

theorem bopbz_orth {F : Type*} [Field F] (a b x y t : F)
    (hx : x ≠ 0) (ht : y = t*x) :
    a*x+b*y = 0 ↔ a+b*t = 0 := by
  rw [ht, show a*x+b*(t*x)=(a+b*t)*x by ring, mul_eq_zero, or_iff_left hx]

theorem bopbz_repeat (p a b : ℝ) :
    (1+p)*a*b-a*b = p*a*b := by ring

theorem bopbz_absorb (x w r c : ℝ)
    (e : x^2 ≤ w+c*r*x+c*r^2) :
    x^2 ≤ 2*w+(c^2+2*c)*r^2 := by
  nlinarith [sq_nonneg (x-c*r)]

theorem bopbz_pair (x r t : ℝ) (hx : 0 ≤ x) (hr : 0 ≤ r)
    (h : t^2 ≤ r^2*(x^2+r*x)) : t ≤ r*(x+r) := by
  by_contra! he
  have e := mul_self_lt_mul_self (by positivity : 0 ≤ r*(x+r)) he
  nlinarith [mul_nonneg (sq_nonneg r) (show 0 ≤ x*r+r^2 by positivity)]

theorem bopbz_cost (M P r x : ℝ) :
    M^2*P*(M*P*r^2)*(M^3*P^2*x^2+M*P*r*(M^2*P*x)) =
      (M^3*P^2)^2*r^2*(x^2+r*x) ∧
    M*r*(P*(M^2*P*x)+M^2*P^2*r) = M^3*P^2*r*(x+r) := by
  constructor <;> ring

theorem bopbz_scales (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let c := 4*s-149
    (22+7+c)/2 ≤ c-22 ∧ (44+c-7)/2 ≤ c-7 ∧ 2*s-107 < 5.5 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bopbz_orth
#print axioms B33.bopbz_repeat
#print axioms B33.bopbz_absorb
#print axioms B33.bopbz_pair
#print axioms B33.bopbz_cost
#print axioms B33.bopbz_scales
