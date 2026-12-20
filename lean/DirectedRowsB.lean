import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bdirectedrows_density (p t : ℝ) (hp : 0 < p) (hq : p ≤ 1/4)
    (ht : -1 ≤ t) : p*((1-p)^2 + (1+p)^2 - 2*(1-p)*(1+p)*t) ≤
      (1+p)^2 - (1-p)^2 := by
  have h' : 0 ≤ 2*p*(1-p)*(1+p)*(t+1) → p*((1-p)^2 + (1+p)^2 - 2*(1-p)*(1+p)*t) ≤
      (1+p)^2 - (1-p)^2 := by
    intro e
    linarith
  exact h' (mul_nonneg (mul_nonneg (mul_nonneg (by positivity) (by linarith)) (by linarith)) (by linarith))

theorem bdirectedrows_radius (p : ℝ) (hp : 0 < p) (hq : p ≤ 1/4) :
    (1+p)/(1-p) ≤ 1+4*p := by
  rw [div_le_iff₀ (by linarith : 0 < 1-p)]
  nlinarith

theorem bdirectedrows_pole (p : ℝ) (hp : 0 < p) (hq : p ≤ 1/4) (l : ℕ) :
    ((1+p)/(1-p))^l*((1-p)/(1+p))^l = 1 := by
  rw [← mul_pow]
  have hn : 1-p ≠ 0 := by linarith
  have he : 1+p ≠ 0 := by linarith
  simp [hn,he]

theorem bdirectedrows_active (x y w p M : ℝ) (hx : x=0 ∨ x=1) (hy : y=0 ∨ y=1)
    (hp : 0 < p) (hw : w ≤ M*p) (hm : 0 ≤ M) :
    ((x-y)/p)^2*w ≤ M*(x/p+y/p) := by
  calc
    _ ≤ ((x-y)/p)^2*(M*p) := mul_le_mul_of_nonneg_left hw (sq_nonneg _)
    _ ≤ _ := by rcases hx with hx|hx <;> rcases hy with hy|hy <;>
                  rw [hx,hy] <;> field_simp <;> linarith

theorem bdirectedrows_absorb (h r k : ℝ) (hr : 0 ≤ r) (hk : 0 ≤ k)
    (hh : h^2 ≤ k*(r^2+h)) : h ≤ k+k*r+r := by
  by_contra! he
  have h1 := mul_lt_mul_of_pos_right he (by nlinarith : 0 < h)
  nlinarith [mul_le_mul_of_nonneg_left (le_trans (by nlinarith : r ≤ k+k*r+r) he.le)
    (show 0 ≤ k*r by positivity)]

theorem bdirectedrows_center :
    40-(27+0.10)=(12.9:ℝ) ∧ 12.9-6.125=(6.775:ℝ) := by norm_num

end B33

#print axioms B33.bdirectedrows_density
#print axioms B33.bdirectedrows_radius
#print axioms B33.bdirectedrows_pole
#print axioms B33.bdirectedrows_active
#print axioms B33.bdirectedrows_absorb
#print axioms B33.bdirectedrows_center
