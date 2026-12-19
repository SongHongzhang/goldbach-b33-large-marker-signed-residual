import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem bblockcomm_weight (a b c d v : ℝ)
    (hx : a^2+b^2=1) (hy : c^2+d^2=1) :
    (a*v-v*c)^2+(b*v-v*d)^2=2*(1-(a*c+b*d))*v^2 := by
  have x := congrArg (fun t : ℝ => t*v^2) hx
  have y := congrArg (fun t : ℝ => t*v^2) hy
  linarith

theorem bblockcomm_phase {𝕜 : Type*} [Field 𝕜] (x y a b : 𝕜)
    (hx : x ≠ 0) (hy : y ≠ 0) (hs : x+y ≠ 0) :
    a/x+b/y=(a+(b-a)*(x/(x+y)))/((x+y)*(x/(x+y))*(1-x/(x+y))) := by
  rw [show 1-x/(x+y)=y/(x+y) by field_simp; ring]
  field_simp
  ring

theorem bblockcomm_diag (m q c t : ℝ) :
    (m*(q-c)^2+(m^2-m)*c^2-t)/(q-1) =
    (m*q^2-2*m*q*c+m^2*c^2-t)/(q-1) := by ring

theorem bblockcomm_cut (x t : ℝ) (hx : 0 ≤ x) (ht : 0 < t) :
    t^2*x^2-x^4 ≤ t^3*min x t := by
  rcases le_total x t with h|h
  · rw [min_eq_left h]
    have p := mul_le_mul_of_nonneg_left h (mul_nonneg (sq_nonneg t) hx)
    linarith [sq_nonneg (x^2)]
  · rw [min_eq_right h]
    have p := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le h 2) (sq_nonneg x)
    linarith [sq_nonneg (t^2)]

theorem bblockcomm_five (s t z : ℝ) (h : 60*t ≤ s)
    (hb : s^5-z ≤ 30*t*s^4) : s^5 ≤ 2*z := by
  have p := mul_le_mul_of_nonneg_right h (sq_nonneg (s^2))
  linarith

theorem bblockcomm_loss (k d : ℝ) (hd : d ≠ 0) :
    (k/d)^10 = k^5*(k/d^2)^5 := by field_simp

end B33

#print axioms B33.bblockcomm_weight
#print axioms B33.bblockcomm_phase
#print axioms B33.bblockcomm_diag
#print axioms B33.bblockcomm_cut
#print axioms B33.bblockcomm_five
#print axioms B33.bblockcomm_loss
