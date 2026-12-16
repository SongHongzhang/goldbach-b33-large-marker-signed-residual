import Mathlib

namespace B33

theorem merged_moment {p : ℝ} (hp : 2 ≤ p) :
    ((p-2)*p+1/p^2)/(p-1)^2 = 1-(p+1)/(p^2*(p-1)) ∧
    1/4 ≤ ((p-2)*p+1/p^2)/(p-1)^2 := by
  have hp' : 0 < p := by linarith
  have h : 0 < p-1 := by linarith
  constructor
  · field_simp
    ring
  · rw [le_div_iff₀ (by positivity)]
    field_simp
    have h1 : 0 ≤ p*(p^2-4) := mul_nonneg hp'.le (by nlinarith)
    have h2 : 0 ≤ 3*p^3-p-2 := by nlinarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hp) h2]

theorem merged_pair (z w : ℂ) :
    (‖z+w‖^4+‖z-w‖^4)/2 ≤ ‖z‖^4+6*‖z‖^2*‖w‖^2+‖w‖^4 := by
  simp only [show ∀ x : ℂ, ‖x‖^4 = (‖x‖^2)^2 from fun x => by ring,
    Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im]
  nlinarith [sq_nonneg (z.re*w.im-z.im*w.re)]

theorem merged_first {a b c x C : ℝ} (hx : 0 < x) (hb : x ≤ b)
    (hc : c ≤ C*x^2) (h : b^3 ≤ a^2*c) : x ≤ C*a^2 := by
  have h1 := pow_le_pow_left₀ hx.le hb 3
  have h2 := mul_le_mul_of_nonneg_left hc (sq_nonneg a)
  apply le_of_mul_le_mul_right _ (sq_pos_of_pos hx)
  nlinarith

theorem merged_length {x y : ℝ} (hx : x = 5/22) (hy : y = 2/11) :
    2*x+y/2 = 6/11 ∧ 2*x+y = 7/11 := by
  constructor <;> linarith

theorem merged_exception {q j e s : ℝ}
    (hq : 85/176-16*e ≤ q) (hj : 1/16-146*e ≤ j) :
    2*(7/11+900*e)-2*(q+j-s) ≤ 2/11+2124*e+2*s := by
  linarith

#print axioms merged_moment
#print axioms merged_pair
#print axioms merged_first
#print axioms merged_length
#print axioms merged_exception
end B33
