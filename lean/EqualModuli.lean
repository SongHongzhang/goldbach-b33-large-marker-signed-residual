import Mathlib

namespace B33

theorem bemqz_zero {F : Type*} [Field F] (a b x y : F)
    (ha : a ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0) (h : a/x-b/y = 0) :
    x-y = (1-b/a)*x := by
  have he : a*y = b*x := (div_eq_div_iff hx hy).mp (sub_eq_zero.mp h)
  field_simp
  grind

theorem bemqz_pole {F : Type*} [Field F] (a b t z : F)
    (ht : t ≠ 0) (hz : z ≠ 0) :
    (z-a)/t - b*(z-a)/(t*z) = (z-a-b+a*b/z)/t := by
  field_simp
  ring

theorem bemqz_count (D J K A C : ℝ) (hd : D ≠ 0) (hj : J ≠ 0) (hk : K ≠ 0) :
    D*(J*K*D+J*K^2*(D*A+C))/(D*J*K)^2 =
    1/(J*K)+A/J+C/(D*J) := by
  field_simp
  ring

theorem bemqz_equal (s x y t a c : ℚ) (hs : s ≤ 56.01)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (ht : t ≤ 112.0001)
    (ha : 0 ≤ a) (hc : 0 ≤ c) :
    let p := s-(x+y)/2-1.5*a-1.5*c
    p-(y-a-c+s+x+y-t)/2 < -16 ∧
    p-(x+y-a-c)/2 < -39 ∧
    p+(x/2-(y-a-c)/2-s+c)/2 < -1.49 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bemqz_cross (s x y t a c : ℚ) (hs : s ≤ 56.01)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (ht : t ≤ 112.0001) :
    let p := s-(x+y)/2-1.5*a-1.5*c
    p+(x/2-s+c)/2 < 1.256-1.5*a-c ∧
    p+((x+11)/2-3*(s-c)/4-(s+x+y-t)/2)/2 < 1.004-1.5*a-9*c/8 ∧
    1.5*40.1-x/2 < 17.66 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bemqz_zero
#print axioms B33.bemqz_pole
#print axioms B33.bemqz_count
#print axioms B33.bemqz_equal
#print axioms B33.bemqz_cross

namespace B33

theorem bemqz_sparse (c : ℚ) (hc : 0 ≤ c) :
    1.256-c-(2.6-c)/2 ≤ -0.044 ∧
    1.004-9*c/8-(2.6-c)/2 ≤ -0.296 := by
  constructor <;> linarith

end B33

#print axioms B33.bemqz_sparse
