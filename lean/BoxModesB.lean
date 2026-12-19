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

theorem bboxmodes_tail {ι : Type*} (S : Finset ι) (n b : ι → ℝ)
    (m v : ℝ) (hm : 0 < m)
    (h : ∀ i ∈ S, b i ≤ m ∧ 2*m < n i)
    (hv : ∑ i ∈ S, (n i - b i)^2 ≤ v) :
    ∑ i ∈ S, n i ≤ 2*v/m := by
  rw [le_div_iff₀ hm, sum_mul]
  apply le_trans _ (mul_le_mul_of_nonneg_left hv (by norm_num : (0:ℝ) ≤ 2))
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  obtain ⟨hb, hn⟩ := h i hi
  nlinarith [mul_nonneg (show 0 ≤ n i by linarith) (show 0 ≤ n i-2*m by linarith),
    mul_nonneg (show 0 ≤ m-b i by linarith) (show 0 ≤ 2*n i-m-b i by linarith)]

theorem bboxmodes_budget {ι : Type*} (S : Finset ι) (area rank cost : ι → ℝ)
    (k q d h : ℝ) (hk : 0 < k) (hq : 0 < q)
    (hc : ∀ i ∈ S, cost i ≤ rank i * (area i/q)*q/k)
    (hd : ∑ i ∈ S, area i * rank i ≤ h*k*d) :
    ∑ i ∈ S, cost i ≤ h*d := by
  have hh := (div_le_iff₀ hk).mpr (show ∑ i ∈ S, area i * rank i ≤ h*d*k by
    convert hd using 1; ring)
  refine le_trans ?_ hh
  rw [div_eq_mul_inv, sum_mul]
  refine sum_le_sum fun i hi => (hc i hi).trans ?_
  apply le_of_eq
  field_simp

theorem bboxmodes_density (q h k t : ℝ) (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) :
    t*q/(h*k) = t/(h*k/q) := by field_simp

theorem bboxmodes_window (s x y z a c g d k l p : ℝ)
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
    2*g < z₀ → 0.801 < r+l-p/2-0.05 ∧ 1.884 < r-p-t-0.10 ∧
      44.99 < d-(r+l-p/2-0.05) ∧ 2*k < x := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bboxmodes_center (r l p t : ℝ) (hr : r = 6) (hl : l = 11)
    (hp : p = 27) (ht : t = -23) :
    r+l-p/2-0.05 = 3.45 ∧ r-p-t-0.10 = 1.9 := by
  constructor <;> linarith

end B33

#print axioms B33.bboxmodes_tail
#print axioms B33.bboxmodes_budget
#print axioms B33.bboxmodes_density
#print axioms B33.bboxmodes_window
#print axioms B33.bboxmodes_center
