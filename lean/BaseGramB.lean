import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bbasegram_scale (n q k l r d : ℝ)
    (hn : 0 < n) (hq : 0 < q) (hk : 0 < k) (hl : 0 < l) (hr : 0 < r) (hd : 0 < d) :
    n*q*k/(q*l*(r*(k/l)/d)*n)=d/r := by field_simp

theorem bbasegram_trace {ι : Type*} (s : Finset ι) (x : ι → ℝ) (j : ι)
    (hj : j ∈ s) : (x j)^4 ≤ ∑ i ∈ s, (x i)^4 :=
  single_le_sum (f := fun i => (x i)^4) (fun i _ => by rw [show (x i)^4=((x i)^2)^2 by ring]; exact sq_nonneg _) hj

theorem bbasegram_mean {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^4 ≤ (s.card:ℝ)^3*(∑ i ∈ s, (x i)^4) := by
  have aux (y : ι → ℝ) : (∑ i ∈ s, y i)^2 ≤ (s.card:ℝ)*(∑ i ∈ s, (y i)^2) := by
    simpa using sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) y
  have h₁ := pow_le_pow_left₀ (sq_nonneg _) (aux x) 2
  have h₂ := mul_le_mul_of_nonneg_left (aux (fun i => (x i)^2)) (sq_nonneg (s.card:ℝ))
  have he : ∀ i, ((x i)^2)^2=(x i)^4 := by intro i; ring
  simp only [he] at h₂
  nlinarith

theorem bbasegram_window (s x y z a c g d k l p m v : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g)
    (_hm : m=p+0.10-l-v) :
    let r := d+k-x
    let j := m+r+l
    j+v-r=p+0.10 ∧ p+0.10-k < -12.8 ∧
      4*j+4*(v-r)-3*k < -11.4 ∧ 2*j+2*(v-r)-k=2*p+0.20-k := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bbasegram_center : (14.1:ℝ)+6+11=31.1 ∧
    4*27.1-3*40=(-11.6:ℝ) ∧ 2*27.1-40=(14.2:ℝ) := by norm_num

end B33

#print axioms B33.bbasegram_scale
#print axioms B33.bbasegram_trace
#print axioms B33.bbasegram_mean
#print axioms B33.bbasegram_window
#print axioms B33.bbasegram_center
