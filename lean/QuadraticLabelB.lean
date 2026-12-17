import Mathlib

namespace B33

theorem bqlyz_diff {F : Type*} [CommRing F] (a b x y : F) :
    (a*y^2+b*y)-(a*x^2+b*x)=(y-x)*(a*(x+y)+b) := by ring

theorem bqlyz_recover {F : Type*} [Field F] [NeZero (2:F)] (a b x y d : F)
    (ha : a ≠ 0) (h : y-x ≠ 0) (hd : d=(y-x)*(a*(x+y)+b)) :
    (d/(y-x)-b)/a=x+y ∧ ((x+y)-(y-x))/2=x := by
  rw [hd,mul_div_cancel_left₀ _ h,add_sub_cancel_right,mul_div_cancel_left₀ _ ha]
  exact ⟨rfl, (div_eq_iff (NeZero.ne (2:F))).mpr (by ring)⟩

theorem bqlyz_parallel {F : Type*} [Field F] (D E a b s d : F)
    (hd : d ≠ 0) (h : D*(a*s+b)=d) (k : E*(a*s+b)=d) : D=E := by
  have hn : a*s+b ≠ 0 := by
    intro hz
    rw [hz,mul_zero] at h
    exact hd h.symm
  exact mul_right_cancel₀ hn (h.trans k.symm)

theorem bqlyz_intersect {F : Type*} [Field F] (s t a b c d : F)
    (hst : s ≠ t) (h : a*s+b=c*s+d) (k : a*t+b=c*t+d) :
    a=c ∧ b=d := by
  have he : a=c := by
    apply mul_right_cancel₀ (sub_ne_zero.mpr hst)
    linear_combination h-k
  rw [he] at h
  exact ⟨he,add_left_cancel h⟩

theorem bqlyz_variance (q m n : ℝ) (hq : 0 < q) :
    m^2/q-m^2/q^2-n^2/q^2 ≤ m^2/q := by
  exact le_trans (sub_le_self _ (by positivity)) (sub_le_self _ (by positivity))

theorem bqlyz_ranges (s : ℝ) (h : 5599/100 ≤ s) :
    let p := 4*s-149
    (23-64:ℝ)/2 = -41/2 ∧ (44-85:ℝ)/2 = -41/2 ∧
    85-p-32+(24+64-85)/4 ≤ -2121/100 ∧
    85-p-85/2+45/4 ≤ -2121/100 ∧ 85-p-32 ≤ -2196/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bqlyz_diff
#print axioms B33.bqlyz_recover
#print axioms B33.bqlyz_parallel
#print axioms B33.bqlyz_intersect
#print axioms B33.bqlyz_variance
#print axioms B33.bqlyz_ranges
