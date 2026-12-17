import Mathlib

namespace B33

theorem bafrz_pair {F : Type*} [Field F] (x y u v t : F) :
    u+v=x*y+t ↔ u+v-x*y=t := by
  constructor <;> intro h <;> linear_combination h

theorem bafrz_lift (x y p : ℕ) (a : x < p) (b : y < p)
    (h : x % p = y % p) : x = y := by
  rwa [Nat.mod_eq_of_lt a, Nat.mod_eq_of_lt b] at h

theorem bafrz_absorb (w x a : ℝ) (h : x^2 ≤ w+a*x) :
    x^2 ≤ 2*w+a^2 := by nlinarith [sq_nonneg (x-a)]

theorem bafrz_weight (l m u w x : ℝ) (h : l^4 ≤ m^2*x)
    (hu : x ≤ 2*w+u^2) : l^4 ≤ 2*m^2*w+(m*u)^2 := by
  nlinarith [mul_le_mul_of_nonneg_left hu (sq_nonneg m)]

theorem bafrz_scales (s : ℝ) (h : 5599/100 ≤ s) (g : s ≤ 56) :
    let k := s-16
    let p := 4*k-85
    (p-3*k/2)/2 ≥ 74875/10000 ∧ 2*p-k ≤ 110 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bafrz_pair
#print axioms B33.bafrz_lift
#print axioms B33.bafrz_absorb
#print axioms B33.bafrz_weight
#print axioms B33.bafrz_scales
