import Mathlib

namespace B33

theorem bfsgz_ratio {F : Type*} [Field F] (k t a b u v w z : F)
    (ht : t ≠ 0) (h : k*u=t*a*v) (g : k*w=t*b*z) :
    a*v*w = b*z*u := by
  apply mul_left_cancel₀ ht
  linear_combination u*g - w*h

theorem bfsgz_label (a b D Y : ℕ)
    (h : a % Y = b % Y) (g : a / Y % D = b / Y % D) :
    a % (Y*D) = b % (Y*D) := by
  rw [Nat.mod_mul, Nat.mod_mul (x := b), h, g]

theorem bfsgz_majority (a b c : ℝ)
    (h : a+b ≤ c) (k : c ≤ 2*b) : a ≤ b := by linarith

theorem bfsgz_count (K D Q Y : ℝ) (hk : 0 < K) (_hq : 0 < Q)
    (h : K^3 ≤ Q*D*Y) : K^7 ≤ (K^4/Q)*Q^2*(D*Y) := by
  field_simp
  linarith

theorem bfsgz_cost (K D Q : ℝ) (hq : Q ≠ 0) (hd : D ≠ 0) :
    (K^3/(Q*D))^2*(K*D)^2 = (K^4/Q)^2 := by
  field_simp

theorem bfsgz_scale (s : ℝ) (lo : 5599/100 ≤ s) (hi : s ≤ 56) :
    let k := s-16
    let f := k+1/2
    let y := 3*k-85-1/2
    let p := 4*k-85
    y ≥ 3447/100 ∧ f-y ≥ 6 ∧ f-6*(f-y) ≤ f/2 ∧
      y+f/2-p ≤ -(20245/1000) ∧ 2*p-y ≤ 231/2 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bfsgz_ratio
#print axioms B33.bfsgz_label
#print axioms B33.bfsgz_majority
#print axioms B33.bfsgz_count
#print axioms B33.bfsgz_cost
#print axioms B33.bfsgz_scale
