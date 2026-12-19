import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bpartm_loss (H K Q : ℝ) (hh : H ≠ 0) (hk : K ≠ 0) (hq : Q ≠ 0) :
    (Q/(H*K^2))*(K^2/Q) = 1/H := by field_simp

theorem bpartm_weight (f t y d : ℝ)
    (hf : 0 ≤ f) (hu : f ≤ 1) (hy : y^2 ≤ d) :
    (f*t*y)^2 ≤ f*t^2*d := by
  calc
    _ = f*t^2*(f*y^2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      ((mul_le_of_le_one_left (sq_nonneg y) hu).trans hy) (mul_nonneg hf (sq_nonneg t))

theorem bpartm_ratio (H K Q : ℝ) (hh : H ≠ 0) (hk : K ≠ 0) :
    (H*K^2)*(Q*K)/(H*K^2)^2 = Q/(H*K) := by field_simp

theorem bpartm_full (s x y z a c g d k l p : ℝ)
    (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (hz : z ≤ 112.0001) (hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (hd : d=x+2*y-2*a-c-g-s) (hk : k=s+x+y-z)
    (hl : l=y-a-c-g) (hp : p=2*s-x-8*a-6*c-2*g) :
    p-g-2*l-5.1 < -0.07 ∧ p+(x-d)/2-k-5.1 < -1 ∧
    p-d/2-5.1/2 < -1 ∧ x-d-k < -0.89 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bpartm_low (s x y z a c g d k l p : ℝ)
    (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (hz : z ≤ 112.0001) (hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (hd : d=x+2*y-2*a-c-g-s) (hk : k=s+x+y-z)
    (hl : l=y-a-c-g) (hp : p=2*s-x-8*a-6*c-2*g) :
    p-g-2*l+5+x/2-d/4-k < -0.23 ∧
    p+(x-d)/2-k+5+x/2-d/4-k < -1.24 := by
  constructor <;> linarith

end B33

#print axioms B33.bpartm_loss
#print axioms B33.bpartm_weight
#print axioms B33.bpartm_ratio
#print axioms B33.bpartm_full
#print axioms B33.bpartm_low
