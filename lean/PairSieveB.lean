import Mathlib

namespace B33

open Finset

theorem bpairsv_block {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (f i)^2 := by
  simpa using sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) f

theorem bpairsv_second (p : ℝ) (hp : 0 < p) :
    p*(1/p-1)^2+(1-p)*(-1)^2 = 1/p-1 := by
  field_simp
  ring

theorem bpairsv_cross (x u v : ℝ) (hx : 0 ≤ x) (hv : 0 ≤ v)
    (hu' : 8*u ≤ x) (hv' : 8*v ≤ x) :
    x*u+x*v+u*v ≤ x^2/2 := by
  nlinarith [mul_le_mul hu' hv' (by positivity) hx, mul_le_mul_of_nonneg_left hu' hx,
    mul_le_mul_of_nonneg_left hv' hx]

theorem bpairsv_small (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    p+7-k-97/100 < -695/100 ∧ -(34:ℝ)/100+33/100 = -1/100 := by
  dsimp
  constructor <;> linarith

theorem bpairsv_support (n d e : ℝ) (hd : 0 < d)
    (h : n^2 ≤ d * (n+2*e)) :
    n^2/d-n ≤ 2*e := by
  rw [sub_le_iff_le_add,div_le_iff₀ hd]
  linarith

end B33

#print axioms B33.bpairsv_block
#print axioms B33.bpairsv_second
#print axioms B33.bpairsv_cross
#print axioms B33.bpairsv_small
#print axioms B33.bpairsv_support
