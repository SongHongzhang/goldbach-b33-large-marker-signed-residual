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

theorem bpositivemode_fibre (r main m : ℝ)
    (hm : 0 ≤ m) (hb : main ≤ m) (hr : 2*m < r) :
    m*r ≤ 2*(r-main)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ r by linarith) (show 0 ≤ r-2*m by linarith),
    mul_nonneg (show 0 ≤ m-main by linarith) (show 0 ≤ 2*r-m-main by linarith)]

theorem bpositivemode_tally {ι : Type*} (S : Finset ι) (n f : ι → ℝ) (m : ℝ)
    (hn : ∀ i ∈ S, n i ≤ m) (hf : ∀ i ∈ S, 0 ≤ f i) :
    ∑ i ∈ S, n i*f i ≤ m * ∑ i ∈ S, f i := by
  rw [mul_sum]
  exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hn i hi) (hf i hi)

theorem bpositivemode_diagonal {ι : Type*} (S : Finset ι) (x : ι → ℝ) (q : ℝ)
    (hq : 0 ≤ q) :
    q*(∑ i ∈ S, (x i)^2) - (∑ i ∈ S, x i)^2 -
      q⁻¹*(∑ i ∈ S, x i)^2 ≤ q*(∑ i ∈ S, (x i)^2) := by
  linarith [sq_nonneg (∑ i ∈ S, x i), mul_nonneg (inv_nonneg.mpr hq) (sq_nonneg (∑ i ∈ S, x i))]

theorem bpositivemode_mean {ι : Type*} (S : Finset ι) (a b : ι → ℝ)
    (m k : ℝ) (hm : 0 ≤ m)
    (ha : ∑ i ∈ S, (a i)^2 ≤ m) (hb : ∑ i ∈ S, (b i)^2 ≤ k) :
    (∑ i ∈ S, a i*b i)^2 ≤ m*k := by
  refine (sum_mul_sq_le_sq_mul_sq S a b).trans ?_
  exact mul_le_mul ha hb (sum_nonneg fun i _ => sq_nonneg (b i)) hm

theorem bpositivemode_scale (h q k : ℝ) (hh : 0 < h) (hq : 0 < q) (hk : 0 < k) :
    (h*k/q)*q/k/h=1 := by field_simp

theorem bpositivemode_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2
    let z₀ := 2*(p-l+0.10)+t-k
    let r := d+k-x
    2*g < z₀ → 3.3 < r ∧ 2*d > x ∧ 2*k < x ∧
      p-2*r-2*l < -0.10 ∧ p-r+t-k < -0.10 ∧
      23.88 < k+l-p-0.10 ∧ 23.88 < 3*k/2-t/2-p-0.10 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bpositivemode_fibre
#print axioms B33.bpositivemode_tally
#print axioms B33.bpositivemode_diagonal
#print axioms B33.bpositivemode_mean
#print axioms B33.bpositivemode_scale
#print axioms B33.bpositivemode_window
