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

theorem bresstrips_piece {ι : Type*} (S : Finset ι) (j : ι) (hj : j ∈ S)
    (x : ι → ℝ) : (x j)^2 ≤ ∑ i ∈ S, (x i)^2 :=
  single_le_sum (f := fun i => (x i)^2) (fun i _ => sq_nonneg (x i)) hj

theorem bresstrips_hit {ι : Type*} (S : Finset ι) (f w : ι → ℝ)
    (hw : ∀ i ∈ S, (f i)^2 ≤ w i) :
    (∑ i ∈ S, |f i|)^2 ≤ (S.card : ℝ) * ∑ i ∈ S, w i := by
  have h : (∑ i ∈ S, |f i|)^2 ≤ (S.card : ℝ) * ∑ i ∈ S, (f i)^2 := by
    simpa using sum_mul_sq_le_sq_mul_sq S (fun _ => (1 : ℝ)) (fun i => |f i|)
  exact h.trans (mul_le_mul_of_nonneg_left (sum_le_sum hw) (by positivity))

theorem bresstrips_scale (q v h k g : ℝ) (hh : 0 < h) (hk : 0 < k) (hg : 0 < g) :
    (q*h*k + v*(k^2/g)*k)/(h*k^4) = q/k^3 + v/(h*k*g) := by
  field_simp

theorem bresstrips_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := 4*k-x-d
    p-k < -0.10 ∧ p-d < -0.10 ∧ p+d-x < -0.10 ∧
    p-l+(x-3*k)/2 < -0.10 ∧ z₀ < 9.236-1.5*g ∧
    (0 < z₀ → 0 < j-2*z₀/3 ∧ j < k ∧
       t+(j-2*z₀/3)/2 < -2*z₀/3-1.74) := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  all_goals first | linarith | (intro hzpos; refine ⟨?_,?_,?_⟩ <;> linarith)

theorem bresstrips_branches (t p l g c : ℝ) (hc : c = 2*(p-l+0.10)+t) :
    p-l+t/2+3*(-2*c/3)/4 = -0.10 ∧
    (c ≤ 2*g → p-l+t/2-g ≤ -0.10) ∧
    p-l+(t-g+(g-c))/2 = -0.10 := by
  refine ⟨?_,?_,?_⟩
  · linarith
  · intro h; linarith
  · linarith

end B33

#print axioms B33.bresstrips_piece
#print axioms B33.bresstrips_hit
#print axioms B33.bresstrips_scale
#print axioms B33.bresstrips_window
#print axioms B33.bresstrips_branches
