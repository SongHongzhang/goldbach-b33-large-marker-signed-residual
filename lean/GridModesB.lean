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

theorem bgridmodes_overlap (x a b t : ℝ)
    (h : x^2 ≤ t + b*x) :
    t + a*x ≤ 2*t + a^2 + b^2 := by
  nlinarith [sq_nonneg (x-b), sq_nonneg (a-x)]

theorem bgridmodes_cells {ι : Type*} (S : Finset ι) (x : ι → ℝ)
    (f : ℝ) (h : ∀ i ∈ S, (x i)^2 ≤ f^2) :
    (∑ i ∈ S, x i)^2 ≤ (S.card:ℝ)^2*f^2 := by
  have a := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) x
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at a
  refine a.trans ?_
  rw [sq (S.card:ℝ), mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  simpa [nsmul_eq_mul] using (sum_le_sum h)

theorem bgridmodes_weight (a m w h : ℝ)
    (hw : w ≤ 4*(a+m)) (hh : 0 ≤ h) :
    w*h ≤ 4*(a*h+m*h) := by
  nlinarith [mul_le_mul_of_nonneg_right hw hh]

theorem bgridmodes_mix {ι : Type*} (S : Finset ι) (f z : ι → ℝ)
    (c b : ℝ) (hc : 0 ≤ c)
    (hf : ∑ i ∈ S, (f i)^2 ≤ c)
    (hz : ∑ i ∈ S, (z i)^2 ≤ b) :
    (∑ i ∈ S, f i*z i)^2 ≤ c*b :=
  (sum_mul_sq_le_sq_mul_sq S f z).trans
    (mul_le_mul hf hz (sum_nonneg fun i _ => sq_nonneg (z i)) hc)

theorem bgridmodes_window (s x y z a c g d k l p : ℝ)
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
    2*g < z₀ → 2.11 < r+l+g/2-p/2-0.05 ∧ 1.884 < r-p-t-0.10 ∧
      2*d+k < 2*x ∧ 2*k < x-4.97 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bgridmodes_overlap
#print axioms B33.bgridmodes_cells
#print axioms B33.bgridmodes_weight
#print axioms B33.bgridmodes_mix
#print axioms B33.bgridmodes_window
