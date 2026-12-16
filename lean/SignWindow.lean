import Mathlib

namespace B33

theorem sw_grid (c t y h : ℤ) (hne : c*t ≠ y*h) :
    1 ≤ |c*t-y*h| := by
  have := abs_pos.mpr (sub_ne_zero.mpr hne)
  omega

theorem sw_layer (u v h t : ℕ) (eq : v*t=h*u)
    (same : v=u) (hu : 0 < u) : t=h := by
  subst v
  have e : u*t=u*h := eq.trans (Nat.mul_comm _ _)
  exact Nat.eq_of_mul_eq_mul_left hu e

theorem sw_phase (s t a b n x z : ℝ) :
    t*n*x+s*n*z+(a-1)*n*(t*x)+(b-1)*n*(s*z) =
    (t*a)*n*x+(s*b)*n*z := by ring

theorem sw_shift (k n y a : ℝ) :
    (a-1)*n*y-k*y = -(k-(a-1)*n)*y := by ring

theorem sw_four (a b c d w x y z : ℂ) :
    ((a*w+b*x+c*y+d*z) - (a*x+b*w+c*z+d*y)
       - (a*y+b*z+c*w+d*x) + (a*z+b*y+c*x+d*w))/4 =
    ((a-b-c+d)/4)*(w-x-y+z) := by ring

theorem sw_project (a b c d : ℂ) :
    (a+b+c+d-(a-b-c+d))/2=b+c ∧
    (a+b+c+d+(a+b-c-d)-(a-b+c-d)-(a-b-c+d))/4=b := by
  constructor <;> ring

theorem sw_single (U V C : ℂ) :
    let a := (U-V)*C
    let b := (U+V)*C
    let c := (-U-V)*C
    let d := (-U+V)*C
    (a+b-c-d)/4=U*C ∧ (a-b+c-d)/4= -V*C := by
  dsimp
  constructor <;> ring

theorem sw_gaps :
    (176:ℚ) - (41.7+3*(11-0.0001)) + 0.2 < 102 ∧
    (175.98:ℚ)-175.93=0.05 ∧ (176:ℚ)-175.98=0.02 ∧
    (175.93:ℚ) > 2*(85+0.0001) := by norm_num

#print axioms sw_grid
#print axioms sw_layer
#print axioms sw_phase
#print axioms sw_shift
#print axioms sw_four
#print axioms sw_project
#print axioms sw_single
#print axioms sw_gaps
end B33
