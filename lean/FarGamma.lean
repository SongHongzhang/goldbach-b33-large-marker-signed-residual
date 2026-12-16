import Mathlib

namespace B33

theorem fg_pair (a b : ℂ) (n : ℕ) :
    (a*b^(2*n+1)) + a*(-b)^(2*n+1) = 0 := by
  rw [pow_succ, pow_succ, pow_mul b 2 n, pow_mul (-b) 2 n, neg_sq]
  ring

theorem fg_second (x : ℂ) :
    (8/3)*((-x/2)^3-3/2*(-x/2)^2+(-x/2)/2) = -x*(x+1)*(x+2)/3 := by
  ring

theorem fg_fourth (v : ℂ) :
    2*(-v/20)*(2^4+(-2)^4) = -16*v/5 := by ring

theorem fg_inverse (a b t : ℂ) :
    (1+a*t+(b+a^2/2)*t^2)*(1-a*t+(a^2/2-b)*t^2) =
    1-2*a*b*t^3+(a^4/4-b^2)*t^4 := by ring

theorem fg_scale (T p : ℝ) (hT : T ≠ 0) :
    (1/4)*(2*p)^2/(T/2)^2 = 4*p^2/T^2 := by
  field_simp
  ring

theorem fg_move (x : ℂ) (k : ℕ) :
    (-4*x^2)^(2*k) = (-2*x)^(2*k)*(-2*x)^(2*k) := by
  rw [← mul_pow, pow_mul (-4*x^2) 2 k, pow_mul (-2*x * (-2*x)) 2 k]
  congr 1
  ring

theorem fg_phase (t x logU logV logn logp logu : ℂ) :
    (x+t/3)*(logU-logn)+(x-t/3)*(logV-logn)+t*(logp-logu) =
    x*(logU+logV-2*logn) + t/3*((logU-3*logu)-(logV-3*logp)) := by ring

theorem fg_limit (δ : ℚ) (hd : δ < 1) :
    (27:ℚ)*6-9*δ > 150 ∧ (27:ℚ)*5-5*δ > 130 := by
  constructor <;> linarith

end B33

#print axioms B33.fg_pair
#print axioms B33.fg_second
#print axioms B33.fg_fourth
#print axioms B33.fg_inverse
#print axioms B33.fg_scale
#print axioms B33.fg_move
#print axioms B33.fg_phase
#print axioms B33.fg_limit
