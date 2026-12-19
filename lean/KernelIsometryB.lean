import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bkiso_vars {F : Type} [Field F] (s u : F)
    (hs : s ≠ 0) (hu : u ≠ 0) (hv : 1-u ≠ 0) :
    (s*u)⁻¹ + (s*(1-u))⁻¹ = (s*u*(1-u))⁻¹ := by
  field_simp
  ring

theorem bkiso_inverse {F : Type} [Field F] (x y : F) (h : x+y ≠ 0) :
    (x+y)*(x/(x+y)) = x ∧ (x+y)*(1-x/(x+y)) = y := by
  constructor <;> field_simp
  ring

theorem bkiso_gauss (x y t : ℂ) (ht : t ≠ 0) :
    (x/t)*(y/t)*t^2=x*y := by field_simp

theorem bkiso_polar (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (x-y)^2 ≤ |x^2-y^2| := by
  rcases le_total x y with h|h
  · nlinarith [neg_le_abs (x^2-y^2), mul_nonneg hx (sub_nonneg.mpr h)]
  · nlinarith [le_abs_self (x^2-y^2), mul_nonneg hy (sub_nonneg.mpr h)]

theorem bkiso_deficit (n r e m a : ℝ) (_hr : 0 ≤ r) (he : 0 ≤ e)
    (h : m-a ≤ r*(n+e)) (k : r ≤ n) :
    m-a ≤ r*n+n*e := by
  nlinarith [mul_nonneg (sub_nonneg.mpr k) he]

theorem bkiso_budget (s x y z a c g : ℝ)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (d k t : ℝ) (hd : 22+2*t+x-d-2*k < -0.09)
    (h1 : d=x+2*y-2*a-c-g-s) (h2 : k=s+x+y-z) :
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    (11.6+2*t+x-d-2*k)/2 < -5.24 ∧
      p-g-2*l < 5.03 ∧ p+(x-d)/2-k < 5.03 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bkiso_vars
#print axioms B33.bkiso_inverse
#print axioms B33.bkiso_gauss
#print axioms B33.bkiso_polar
#print axioms B33.bkiso_deficit
#print axioms B33.bkiso_budget
