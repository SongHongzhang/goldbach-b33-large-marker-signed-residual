import Mathlib

namespace B33

theorem us_cover {a : ℝ} {v : ℕ} (ha : 7/24 < a)
    (h : (v : ℝ) * a ≤ 1) : v ≤ 2 ∨ v = 3 := by
  by_contra! h'
  have h4 : 4 ≤ v := by omega
  have h4' : (4 : ℝ) ≤ v := by exact_mod_cast h4
  nlinarith

theorem us_ceiling {v : ℕ} (hv : 21 ≤ v) : 7 * ((v+3)/4) ≤ 2*v := by
  omega

theorem us_deep {t m d : ℝ} (ht : t ≤ 1/1000000)
    (hm : m ≤ 2/7+400*t) (hd : 1-3*m ≤ d) :
    m < 7/24 ∧ 6*t < d ∧ 1/8 < d := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem us_light {α : ℝ} (hα : 7/24 < α) (h : α ≤ 1) :
    let μ := 34/100-α/3
    let a := α/3-6/100
    1/150 ≤ μ ∧ (1-α)/3 ≤ μ ∧ 0 < a ∧
    μ+a+2/1000 ≤ 282/1000 ∧ a+1/1000+1/2000 < 275/1000 ∧
    65/1000 ≤ a+7/24-α/2 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem us_cube {p r : ℝ} (hp : 7/24 < p) (hr : 0 ≤ r)
    (h : 3*p+r = 1) :
    p/2+r < 13/48 ∧ 7*p/8+r/4 ≤ 7/24 := by
  constructor <;> linarith

theorem us_transfer {c y k d : ℝ} (hc : c < 13/14)
    (hy : y ≤ c) (hy' : 4/5 < y) (hk : k ≤ 2/7)
    (hk' : 13/48-(13/48-7*c/24)/4 ≤ k)
    (hd : 0 ≤ d) (hd' : d ≤ (13/48-7*c/24)/4) :
    let u := (13/48-7*c/24)/4
    0 < u ∧ (7/24+2*u)*y ≤ k-d ∧ k-d < y := by
  dsimp
  refine ⟨by linarith, ?_, by linarith⟩
  have h : 0 < (13/48-7*c/24)/4 := by linarith
  nlinarith [mul_nonneg h.le (show 0 ≤ 1-y by linarith)]

theorem us_short {x k u : ℝ} (hx : x ≤ 35/48) (hk : k < 13/48-u) :
    x+k < 1-u ∧ x+(4/5)/3 ≤ 239/240 := by
  constructor <;> linarith

end B33
#print axioms B33.us_cover
#print axioms B33.us_ceiling
#print axioms B33.us_deep
#print axioms B33.us_light
#print axioms B33.us_cube
#print axioms B33.us_transfer
#print axioms B33.us_short
