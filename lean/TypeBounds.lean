import Mathlib

namespace B33

theorem tb_eval (a b x y e : ℤ) :
    x+y-1 - a*(y-1) - b*(x-1) - 2*e =
    (1-b)*x+(1-a)*y+a+b-1-2*e := by ring

theorem tb_no_g {x y f g : ℤ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hf : 1 ≤ f) (hg : 1 ≤ g) (hu : x ≤ f) (hv : y ≤ g) :
    -(f*g) ≤ x+y-1 ∧ x+y-1 ≤ f*g := by
  have h := mul_nonneg (sub_nonneg.mpr hf) (sub_nonneg.mpr hg)
  constructor <;> nlinarith

theorem tb_one {b x y f g : ℤ} (hb : 1 ≤ b)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hf : 1 ≤ f) (hg : b ≤ g)
    (hu : x ≤ f) (hv : y+b-1 ≤ g) :
    -(f*g) ≤ y+(b-1)*(1-x) ∧ y+(b-1)*(1-x) ≤ f*g := by
  have h1 := mul_le_mul_of_nonneg_left hu (sub_nonneg.mpr hb)
  have h2 := mul_le_mul_of_nonneg_right hg (by linarith : 0 ≤ f)
  have h3 := mul_le_mul_of_nonneg_right hf (by linarith : 0 ≤ g)
  constructor <;> nlinarith

theorem tb_two {u v x y e f g : ℤ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (he : 0 ≤ e)
    (hf : u+1 ≤ f) (hg : v+1 ≤ g) (hu' : 2*u ≤ f) (hv' : 2*v ≤ g)
    (hxf : x ≤ f) (hyg : y ≤ g) (hh : 2*e ≤ 1+u+v) :
    -(f*g) ≤ 1+u+v-v*x-u*y-2*e ∧ 1+u+v-v*x-u*y-2*e ≤ f*g := by
  have h1 := mul_le_mul_of_nonneg_left hxf hv
  have h2 := mul_le_mul_of_nonneg_left hyg hu
  have h3 := mul_le_mul_of_nonneg_right hu' (by linarith : 0 ≤ g)
  have h4 := mul_le_mul_of_nonneg_right hv' (by linarith : 0 ≤ f)
  have h5 := mul_le_mul_of_nonneg_right hf (by linarith : 0 ≤ g)
  have h6 := mul_le_mul_of_nonneg_left hg (by linarith : 0 ≤ u+1)
  constructor <;> nlinarith [mul_nonneg hu hv, mul_nonneg hv hx, mul_nonneg hu hy]

theorem tb_range {u v x y e : ℤ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (he : 0 ≤ e) (hs : u+v+e ≤ 14)
    (h1 : x ≤ 35) (h2 : y ≤ 35) :
    -475 ≤ 1+u+v-v*x-u*y-2*e ∧ 1+u+v-v*x-u*y-2*e ≤ 15 := by
  constructor <;> nlinarith [mul_le_mul_of_nonneg_left h1 hv,
    mul_le_mul_of_nonneg_left h2 hu, mul_nonneg hv hx, mul_nonneg hu hy]

theorem tb_side {b x y : ℤ} (hb : 1 ≤ b) (hh : b ≤ 8)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (h1 : x ≤ 3) (h2 : y ≤ 35) :
    -14 ≤ y+(b-1)*(1-x) ∧ y+(b-1)*(1-x) ≤ 42 := by
  constructor <;> nlinarith [mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr hb)]

theorem tb_short : (6:ℤ)-3*2*2-1 = -7 ∧ (3:ℤ)-2*2 = -1 ∧
    (2:ℤ)*1-1 = 1 ∧ (1:ℤ)-2 = -1 := by norm_num

theorem tb_extreme :
    (-475:ℚ)/(40320*40320) = -19/65028096 ∧ (42:ℚ)/40320 = 1/960 := by
  norm_num

end B33

#print axioms B33.tb_eval
#print axioms B33.tb_no_g
#print axioms B33.tb_one
#print axioms B33.tb_two
#print axioms B33.tb_range
#print axioms B33.tb_side
#print axioms B33.tb_short
#print axioms B33.tb_extreme
