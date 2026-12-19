import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bgcdsquare_ratio (a b c d u v : ℤ)
    (ha : a ≠ 0) (hab : a*d=b*c) (hu : u*a=v*c) : u*b=v*d := by
  apply mul_left_cancel₀ ha
  calc
    _ = b*(u*a) := by ring
    _ = v*(b*c) := by rw [hu]; ring
    _ = _ := by rw [←hab]; ring

theorem bgcdsquare_scale (a b i j u v t : ℤ) (h : u*a=v*b) :
    u*(a*(t*i))=v*(b*(t*i)) ∧ u*(a*(t*j))=v*(b*(t*j)) := by
  simp [← mul_assoc,h]

theorem bgcdsquare_cut (r b c : ℕ) :
    max r b ≤ c ↔ r ≤ c ∧ b ≤ c := max_le_iff

theorem bgcdsquare_packet {I : Type*} [Fintype I] (a x y : I → ℝ)
    (p m : ℝ) (hp : 0 ≤ p) (hx : ∑ i, (x i)^2 ≤ m) (hy : ∑ i, (y i)^2 ≤ m)
    (ha : ∀ i, 2*a i ≤ p*((x i)^2+(y i)^2)) :
    ∑ i, a i ≤ p*m := by
  have h := sum_le_sum (s := univ) fun i _ => ha i
  rw [← mul_sum, ← mul_sum, sum_add_distrib] at h
  nlinarith [mul_le_mul_of_nonneg_left hx hp,mul_le_mul_of_nonneg_left hy hp]

theorem bgcdsquare_sum (u v : ℝ) : (u+v)^2 ≤ 2*(u^2+v^2) := by
  nlinarith [sq_nonneg (u-v)]

theorem bgcdsquare_rank (k q h : ℝ) (hk : 0 < k) (hq : 0 < q) (hh : 0 < h) :
    h*(k^4/(q*h))*(q/k^2)^2=q := by field_simp

theorem bgcdsquare_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    0 < z₀ → 10.49 < 4*k-x-d ∧ 4*k-x-d < k ∧
    d-x < t-z₀-1.76 ∧ 2*k < x := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bgcdsquare_ratio
#print axioms B33.bgcdsquare_scale
#print axioms B33.bgcdsquare_cut
#print axioms B33.bgcdsquare_packet
#print axioms B33.bgcdsquare_sum
#print axioms B33.bgcdsquare_rank
#print axioms B33.bgcdsquare_window
