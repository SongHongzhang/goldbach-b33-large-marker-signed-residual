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

theorem bmodelimit_mean {ι : Type*} (S : Finset ι) (x y : ι → ℝ)
    (m r : ℝ) (hm : 0 ≤ m)
    (hx : ∑ i ∈ S, (x i)^2 ≤ m)
    (hy : ∑ i ∈ S, (y i)^2 ≤ r) :
    (∑ i ∈ S, x i*y i)^2 ≤ m*r :=
  (sum_mul_sq_le_sq_mul_sq S x y).trans
    (mul_le_mul hx hy (sum_nonneg fun i _ => sq_nonneg (y i)) hm)

theorem bmodelimit_scale (q h k l : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) :
    ((q*l)^2 * ((h*k/q)*k*l^2))/(h*k^2*l^2)^2 = 1/((h*k/q)*k) := by
  field_simp

theorem bmodelimit_weight (x m n : ℝ) (hm : 0 < m) (hn : 0 ≤ n)
    (hx : n ≤ x) :
    n/max m x ≤ 1 ∧ n/max m x ≤ n/m ∧ max m x ≤ m+x := by
  have h := le_max_left m x
  refine ⟨(div_le_one (lt_of_lt_of_le hm h)).mpr (hx.trans (le_max_right _ _)),
    div_le_div_of_nonneg_left hn hm h, ?_⟩
  exact max_le (by linarith) (by linarith)

theorem bmodelimit_discard {ι : Type*} (S : Finset ι) (x : ι → ℝ)
    (a : ℝ) (h : ∀ i ∈ S, a ≤ x i) :
    (S.card:ℝ)*a ≤ ∑ i ∈ S, x i := by
  simpa [nsmul_eq_mul] using (sum_le_sum h)

theorem bmodelimit_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let r := d+k-x
    let v := z₀/2-g
    let a₀ := 3*k-x-2*l-v/2
    let b₀ := 2*l+t
    2*g < z₀ → 0 < v ∧ v < 4.62 ∧ 2*k-x < -v ∧
      p+0.10+t/2-g-l = v ∧ p+0.10+(x-g-3*k)/2-l < 0 ∧
      p+0.10 < k ∧ p+0.10 < d ∧ 2*d > x ∧
      2.398 < r ∧ 4.796 < r-2*b₀ ∧ 3.597 < a₀ ∧ 4.796 < a₀-b₀ := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem bmodelimit_center (p k l d : ℝ) (hp : p = 27) (hk : k = 40)
    (hl : l = 11) (hd : d = 2) :
    p+0.10-l-d = 14.1 ∧ k-l-d = 27 ∧ k-p-0.10 = 12.9 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bmodelimit_mean
#print axioms B33.bmodelimit_scale
#print axioms B33.bmodelimit_weight
#print axioms B33.bmodelimit_discard
#print axioms B33.bmodelimit_window
#print axioms B33.bmodelimit_center
