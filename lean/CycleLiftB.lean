import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcyclelift_factor (b a c r t m z d : ℤ) (hd : t-r=c*d)
    (hz : b*r*t-a*d=m*z) :
    (c*b*r-a)*(c*b*t+a)=c^2*b*m*z-a^2 := by
  rw [mul_assoc (c^2*b) m, ← hz]
  have ht : t = c*d+r := by omega
  rw [ht]
  ring

theorem bcyclelift_edge (A C g h r t s q n : ℤ)
    (he : A*(t-r)-C*g*h*r*t*s=q*n) (hn : n=0) :
    h ∣ A*(t-r) := by
  refine ⟨C*g*r*t*s, ?_⟩
  rw [hn, mul_zero, sub_eq_zero] at he
  rw [he]
  ring

theorem bcyclelift_window (k d x l g v : ℝ) (hk : k ≤ 40.02)
    (hd : 45.88 ≤ d) (hx : 84.99 ≤ x) (hl : l+g ≤ 11) (hv : v < 4.62) :
    k-d+v < 0 ∧ x-k-l-g > 33 ∧ 2*k < x := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bcyclelift_count (k x l g c : ℝ) :
    let t := (x+l-k-g)/2-c
    t+2*k+c-x-l=(3*k-x-l-g)/2 ∧ k-g-c-t=(3*k-x-l-g)/2 := by
  dsimp
  constructor <;> ring

theorem bcyclelift_center :
    (3*40-85-11)/2=(12:ℝ) ∧ (3*40-85)/2-11=(6.5:ℝ) ∧
      (85+11-40)/2-11=(17:ℝ) := by norm_num

end B33

#print axioms B33.bcyclelift_factor
#print axioms B33.bcyclelift_edge
#print axioms B33.bcyclelift_window
#print axioms B33.bcyclelift_count
#print axioms B33.bcyclelift_center
