import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bmovingframe_excess (n r mass a t f : ℝ)
    (_hn : 0 ≤ r) (hr : r ≤ n) (ht : 0 ≤ t)
    (bound : mass ≤ a*r+f) (_ha : 0 ≤ a) :
    mass-t*n ≤ a*r+f-t*r := by
  nlinarith [mul_le_mul_of_nonneg_left hr ht]

theorem bmovingframe_count (n m a t v : ℝ)
    (ht : 2*a ≤ t) (hm : n*t ≤ m) (hn : 0 ≤ n)
    (ha : 0 ≤ a) (hv : (m-a*n)^2 ≤ n*v) :
    n*t^2 ≤ 4*v ∨ n = 0 := by
  rcases hn.eq_or_lt with h|h
  · exact Or.inr h.symm
  left
  apply le_of_mul_le_mul_left _ h
  have hx : n*t ≤ 2*(m-a*n) := by nlinarith
  have hy : 0 ≤ n*t := mul_nonneg hn (by linarith)
  nlinarith [pow_le_pow_left₀ hy hx 2]

theorem bmovingframe_upper {ι : Type*} (S : Finset ι) (x w : ι → ℝ)
    (g t : ℝ) (hg : 0 < g) (ht : 0 < t)
    (h : ∀ i ∈ S, t ≤ x i ∧ w i ≤ 1/g) :
    (∑ i ∈ S, x i*w i)*(g*t) ≤ ∑ i ∈ S, (x i)^2 := by
  rw [sum_mul]
  refine sum_le_sum fun i hi => ?_
  obtain ⟨hx,hw⟩ := h i hi
  have hv := (le_div_iff₀ hg).mp hw
  have hp := ht.le.trans hx
  rw [sq]
  calc
    _ = x i*(w i*g*t) := by ring
    _ ≤ x i*x i := mul_le_mul_of_nonneg_left (by nlinarith) hp

theorem bmovingframe_collision {ι : Type*} (S : Finset ι) (x a : ι → ℝ) :
    (∑ i ∈ S, x i*(a i)^2)^2 ≤ (∑ i ∈ S, (x i)^2)*(∑ i ∈ S, (a i)^4) := by
  have hf : ∀ i, ((a i)^2)^2 = (a i)^4 := by intro i; ring
  refine (sum_mul_sq_le_sq_mul_sq S x (fun i => (a i)^2)).trans (le_of_eq ?_)
  exact congrArg (fun t : ℝ => (∑ i ∈ S, (x i)^2)*t) (sum_congr rfl fun i _ => hf i)

theorem bmovingframe_cost (h k l r d t : ℝ) (hh : 0 < h) (hk : 0 < k)
    (hl : 0 < l) (hr : 0 < r) :
    ((r / (r*(k/l)/d))^2 * ((h/l)/(h^2*l)) * (h*k^2*t)) = d^2*t := by
  by_cases hd : d = 0
  · subst d
    simp
  field_simp

theorem bmovingframe_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    (w : ℝ) → 2*g < z₀ →
      p+0.10-k < -12 ∧ x-3*k < t-g ∧ 2*l-2*d < t-g ∧
      (2*w+t-g)+2*(p+0.10-l-w)=z₀-g ∧ z₀-g < 9.24 := by
  dsimp
  intro w hpos
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bmovingframe_excess
#print axioms B33.bmovingframe_count
#print axioms B33.bmovingframe_upper
#print axioms B33.bmovingframe_collision
#print axioms B33.bmovingframe_cost
#print axioms B33.bmovingframe_window
