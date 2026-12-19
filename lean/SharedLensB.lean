import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Prime.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bsharedlens_prime (a b h w l v : ℤ) (ha : Prime a)
    (hb : ¬a ∣ b) (hh : ¬a ∣ h) (hw : ¬a ∣ w) :
    b^2*h^2*w ≠ a^2*l^2*v := by
  intro he
  have hd : a ∣ b^2*h^2*w := by
    rw [he]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_pow_self a (by decide : 2 ≠ 0)) _) _
  rcases ha.dvd_or_dvd hd with hp|hp
  · rcases ha.dvd_or_dvd hp with hu|hu
    · exact hb (ha.dvd_of_dvd_pow hu)
    · exact hh (ha.dvd_of_dvd_pow hu)
  · exact hw hp

theorem bsharedlens_small (q x y : ℤ) (h : q ∣ x-y) (hs : |x-y| < q) :
    x = y := by
  by_contra hne
  have hd : q ∣ |x-y| := by
    rcases le_total 0 (x-y) with hh|hh
    · rwa [abs_of_nonneg hh]
    · rw [abs_of_nonpos hh]
      exact dvd_neg.mpr h
  exact (not_le.mpr hs) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hne)) hd)

theorem bsharedlens_factor (a b h l r t : ℤ) :
    b^2*h^2*r^2-a^2*l^2*t^2 = (b*h*r-a*l*t)*(b*h*r+a*l*t) := by ring

theorem bsharedlens_weights {ι : Type*} (s : Finset ι) (w : ι → ℝ) (n : ℝ)
    (hw : ∑ i ∈ s, w i = 1)
    (h : ∀ i ∈ s, 0 ≤ w i ∧ w i ≤ n) :
    ∑ i ∈ s, (w i)^2 ≤ n := by
  calc
    _ ≤ ∑ i ∈ s, n*w i := sum_le_sum fun i hi => by
      rw [sq]
      exact mul_le_mul_of_nonneg_right (h i hi).2 (h i hi).1
    _ = n := by rw [← mul_sum, hw, mul_one]

theorem bsharedlens_window (s x y z a c g d k l p m v : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g)
    (_hv : 1.199 < v) (_hr : 2*v ≤ d+k-x) (_hm : m=p+0.10-l-v)
    (_hp0 : 2*g < 2*(p-l+0.10)+(x-d)/2-k) :
    7.82 < m ∧ m < 15.93 ∧ d+k-x < 6.001 ∧
    2*m+15+k < x-0.1 ∧ d+m+6.1 < x-12 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bsharedlens_prime
#print axioms B33.bsharedlens_small
#print axioms B33.bsharedlens_factor
#print axioms B33.bsharedlens_weights
#print axioms B33.bsharedlens_window
