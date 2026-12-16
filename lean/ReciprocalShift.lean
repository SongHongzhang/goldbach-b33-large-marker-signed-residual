import Mathlib

namespace B33

variable {F : Type*} [Field F]

theorem rcsh_change (h c D : F) (hh : h ≠ 0) (_hc : 1+c*h ≠ 0) :
    D/(h/(1+c*h)) = D/h + D*c := by field_simp

theorem rcsh_pole (c : F) (hc : c ≠ 0) :
    1+c*(-1/c)=0 ∧ 1/(-1/c)+c=0 := by
  constructor <;> field_simp <;> ring

theorem rcsh_matrix (z w h c : F) (hc : c ≠ 0) (hh : 1+c*h ≠ 0) :
    h*z-h/(1+c*h)*w =
    (1+c*h)*z/c+w/(c*(1+c*h))-(z+w)/c := by
  generalize he : 1+c*h = y at hh ⊢
  field_simp
  rw [← he]
  ring

theorem rcsh_mix (m h C D : F) (hm : m ≠ 0) (hh : h ≠ 0) (hk : m-h ≠ 0) :
    C/h + D/(m-h) = (C+D + D*(h/(m-h)) + C*((m-h)/h))/m := by
  field_simp; ring

theorem rcsh_back (v m : F) (hm : m ≠ 0) (hv : 1+v ≠ 0) :
    (m*v/(1+v))/(m-m*v/(1+v))=v := by
  rw [show m-m*v/(1+v)=m/(1+v) by field_simp; ring]
  field_simp

theorem rcsh_support (u W a t s : ℝ) (hu : 0 ≤ u) (hw : 0 ≤ W)
    (ht : a*t ≤ W) (h : u-W ≤ a*s) (h' : a*s ≤ max (u-W) 0 + a*t) :
    |u-a*s| ≤ W := by
  have : max (u-W) 0 ≤ u := max_le (by linarith) hu
  rw [abs_le]; constructor <;> linarith

theorem rcsh_weight (x y : ℝ) :
    x*y ≤ (x^2+y^2)/2 := by nlinarith [sq_nonneg (x-y)]

theorem rcsh_scale :
    (85.0001/2-57.6995 : ℚ) < -15.19 ∧
    (-15.19+6 : ℚ) < -9.18 ∧ (5.12-9.18 : ℚ) < -4 := by norm_num

end B33

#print axioms B33.rcsh_change
#print axioms B33.rcsh_pole
#print axioms B33.rcsh_matrix
#print axioms B33.rcsh_mix
#print axioms B33.rcsh_back
#print axioms B33.rcsh_support
#print axioms B33.rcsh_weight
#print axioms B33.rcsh_scale
