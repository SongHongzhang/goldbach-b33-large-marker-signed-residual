import Mathlib

namespace B33

theorem clean_masks {K t : ℂ} (x y : ℂ)
    (hx : x*K = x*t) (hy : y*K = y*t) :
    (1-x)*(1-y)*K = (K-x*y) - x*t - y*t + x*y*(1+t) := by
  linear_combination (y-1)*hx - hy

theorem clean_shift {F : Type*} [Field F] {a b c w n m l : F}
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hw : w ≠ 0) :
    n/w * (a*c*m) * (b*c*l) / (a*b*c)^3 = n/(w*a^2*b^2*c)*m*l := by
  field_simp

theorem clean_volume {a b c r w : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (r*(a*b*c))^3*w/(a*c*(b*c)) = r^3*(w*a^2*b^2*c) := by
  field_simp

theorem clean_discount (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    -(a+b) - (b+c)/2 ≤ -(a+b+c)/2 ∧
    -(a+b) - (b+c) - (a+b+c)/4 ≤ -(a+b+c)/2 := by
  constructor <;> linarith

theorem clean_support {m n q j : ℝ}
    (hm : |m-80| ≤ 0.0001) (hn : |n-32| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hj : |j-11| ≤ 0.0001) :
    n < q/2 ∧ m < q ∧
    2*m+n-2*(q+j) ≤ 0.0007 ∧
    m+2*n-3*(q+j)/2 ≤ 0.0006 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

theorem clean_frequency {F : Type*} [Field F] {a l u t : F}
    (hu : u ≠ 0) (ht : t ≠ 0) :
    t + a*l/u = 0 ↔ u = -a*l/t := by
  rw [← eq_neg_iff_add_eq_zero, eq_div_iff ht]
  constructor
  · intro h
    rw [h]
    field_simp
  · intro h
    rw [← neg_div, eq_div_iff hu, mul_comm t, h, neg_mul]

#print axioms clean_masks
#print axioms clean_shift
#print axioms clean_volume
#print axioms clean_discount
#print axioms clean_support
#print axioms clean_frequency
end B33
