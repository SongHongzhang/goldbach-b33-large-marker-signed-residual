import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bquotbands_linear (r v t y a c m j : ℤ)
    (h : (a+t*y)*r-t*c=m*j) :
    r ∣ t*c+m*j ∧ ((a+t*(y+v))*r-t*c=m*j+t*v*r) := by
  constructor
  · exact ⟨a+t*y, by rw [← h]; ring⟩
  · rw [← h]
    ring

theorem bquotbands_nonzero (t c m j : ℤ) (h : ¬m ∣ t*c) :
    t*c+m*j ≠ 0 := by
  intro he
  exact h ⟨-j, by linarith⟩

theorem bquotbands_rows (A q g u h r x y k l v w : ℤ)
    (hx : A*(x-r)-q*g*u*k=h*v) (hy : A*(y-r)-q*g*u*l=h*w) :
    h ∣ A*(x-y)-q*g*u*(k-l) := by
  refine ⟨v-w, ?_⟩
  rw [mul_sub h,← hx,← hy]
  ring

theorem bquotbands_step (q u x c s t k l : ℤ)
    (h : q*u*(k-l)=c*x*(s-t)) (hc : ∃ a b : ℤ, a*(q*u)+b*x=1) :
    x ∣ k-l := by
  obtain ⟨a,b,hab⟩ := hc
  refine ⟨a*c*(s-t)+b*(k-l), ?_⟩
  calc
    _ = (a*(q*u)+b*x)*(k-l) := by rw [hab,one_mul]
    _ = a*(q*u*(k-l))+b*x*(k-l) := by ring
    _ = _ := by rw [h]; ring

theorem bquotbands_center :
    (40+(49.8-96)/2:ℝ)=16.9 ∧ (49.8-40:ℝ)<12.9 ∧
    (40+16.9-12.9:ℝ)<51-4.6 ∧ (16.9+11:ℝ)=27.9 := by norm_num

end B33

#print axioms B33.bquotbands_linear
#print axioms B33.bquotbands_nonzero
#print axioms B33.bquotbands_rows
#print axioms B33.bquotbands_step
#print axioms B33.bquotbands_center
