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

theorem bphasegroups_factor (h l v w a b : ℤ)
    (he : a*h*l = b*(v*l-w*h)) :
    (a*h-b*v)*(a*l+b*w) = -b^2*v*w := by
  have hm := congrArg (fun z : ℤ => a*z) he
  linarith only [hm]

theorem bphasegroups_sum {ι : Type*} (S : Finset ι) (f : ι → ℝ)
    (A B X Y : ℝ) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (hs : ∑ i ∈ S, f i ≤ X+Y)
    (hf : ∀ i ∈ S, 0 ≤ f i ∧ f i ≤ A ∧ f i ≤ B)
    (hx : 0 ≤ X) (hy : 0 ≤ Y) :
    ∑ i ∈ S, (f i)^2 ≤ A*X+B*Y := by
  have hm : ∑ i ∈ S, (f i)^2 ≤ min A B * ∑ i ∈ S, f i := by
    rw [mul_sum]
    refine sum_le_sum fun i hi => ?_
    obtain ⟨h0,h1,h2⟩ := hf i hi
    rw [sq]
    exact mul_le_mul_of_nonneg_right (le_min h1 h2) h0
  refine hm.trans ((mul_le_mul_of_nonneg_left hs (le_min ha hb)).trans ?_)
  rw [mul_add]
  exact add_le_add (mul_le_mul_of_nonneg_right (min_le_left A B) hx)
    (mul_le_mul_of_nonneg_right (min_le_right A B) hy)

theorem bphasegroups_gcd (n m z u p : ℝ) (hz : 0 < z) :
    z*u*(p*n*m/z)+n*m*(p*u)=2*p*n*m*u := by
  field_simp
  ring

theorem bphasegroups_scale (q h k l c : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hc : 0 < c) (hl : 0 < l) (hq : 0 < q) :
    (q*l*k^2)*((h^2/c)^2/(q*l)+(h^2/c)/l) =
      (k*h^2/c)^2+q*k^2*h^2/c := by
  field_simp

theorem bphasegroups_layer (c t : ℝ) (hc : 0 ≤ c) (ht : 0 ≤ t) :
    min c t ^ 2 ≤ c*t := by
  rw [sq]
  exact mul_le_mul (min_le_left _ _) (min_le_right _ _) (le_min hc ht) hc

theorem bphasegroups_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := k+l-p-0.10
    let r := d+k-x
    2*g < z₀ → j-k < -5.05 ∧ j/2+t+l/2 < -0.94 ∧
      j+(r-p-t-0.10)-d-l < -24 ∧
      j+(x+r-p-t-0.10)/2-d-k < -12.9 := by
  dsimp
  intro hpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bphasegroups_factor
#print axioms B33.bphasegroups_sum
#print axioms B33.bphasegroups_gcd
#print axioms B33.bphasegroups_scale
#print axioms B33.bphasegroups_layer
#print axioms B33.bphasegroups_window
