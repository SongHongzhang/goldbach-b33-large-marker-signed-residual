import Mathlib

namespace B33

theorem wp_mellin (a b x : ℂ) :
    (x+a)*(x+b)*(x-a-b) = x^3+(a*b-(a+b)^2)*x-a*b*(a+b) := by ring

theorem wp_second (x y e : ℂ) :
    x^3+e*x+y^3+e*y = (x+y)*(x^2-x*y+y^2+e) := by ring

theorem wp_third (x y u v : ℂ) :
    (x+y-2)*u-x^3-((x-2)*u+x*v-x*(x^2-x*y+y^2)) =
    y*u-x*v+x*y*(y-x) := by ring

def wpA (x y u v : ℂ) := u+v-x^2+x*y-y^2
def wpB (x y u v : ℂ) := y*u-x*v+x*y*(y-x)

theorem wp_twist (x y u v k : ℂ) :
    wpA (x+k) (y-k) u v + 3*k^2 = wpA x y u v - 3*k*(x-y) ∧
    wpB (x+k) (y-k) u v + k*wpA (x+k) (y-k) u v + k^3 =
    wpB x y u v - 3*k*x*y := by
  unfold wpA wpB
  constructor <;> ring

theorem wp_shift (a b k : ℂ) :
    let c := -a-b
    (a+k)+(b+k)+(c+k)=3*k ∧
    (a+k)*(b+k)+(c+k)*((a+k)+(b+k))=a*b+c*(a+b)+3*k^2 ∧
    (a+k)*(b+k)*(c+k)=a*b*c+k*(a*b+c*(a+b))+k^3 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem wp_small (x y : ℂ) (h : ‖x‖ ≤ ‖y‖) :
    ‖x‖ ≤ Real.sqrt ‖x*y‖ ∧ ‖y‖ ≤ ‖x+y‖ + Real.sqrt ‖x*y‖ := by
  have e : ‖x‖ ≤ Real.sqrt ‖x*y‖ := by
    rw [norm_mul]
    exact Real.le_sqrt_of_sq_le (by nlinarith [mul_le_mul_of_nonneg_left h (norm_nonneg x)])
  refine ⟨e, ?_⟩
  have r := norm_sub_le (x+y) x
  rw [add_sub_cancel_left] at r
  exact r.trans (by gcongr)

theorem wp_largest (x y z k : ℂ) (hs : x+y+z=3*k)
    (h : ‖x‖ ≤ ‖y‖) (g : ‖y‖ ≤ ‖z‖) : ‖k‖ ≤ ‖z‖ := by
  have t := norm_add_le (x+y) z
  rw [hs, norm_mul, Complex.norm_ofNat] at t
  linarith [norm_add_le x y]

theorem wp_recover (x y z : ℂ) (h : z ≠ 0) :
    ‖x*y‖ = ‖x*y*z‖/‖z‖ ∧
    ‖x+y‖ ≤ (‖x*y+z*(x+y)‖+‖x*y‖)/‖z‖ := by
  constructor
  · rw [norm_mul (x*y) z, mul_div_cancel_right₀ _ (norm_ne_zero_iff.mpr h)]
  · apply (le_div_iff₀ (norm_pos_iff.mpr h)).mpr
    have t := norm_sub_le (x*y+z*(x+y)) (x*y)
    rw [add_sub_cancel_left, norm_mul z, mul_comm ‖z‖] at t
    exact t

end B33

#print axioms B33.wp_mellin
#print axioms B33.wp_second
#print axioms B33.wp_third
#print axioms B33.wp_twist
#print axioms B33.wp_shift
#print axioms B33.wp_small
#print axioms B33.wp_largest
#print axioms B33.wp_recover
