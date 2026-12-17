import Mathlib

namespace B33

theorem bonebond_outer (a b c d : ℝ) :
    (a*b)*(c*d) = (a*d)*(c*b) := by ring

theorem bonebond_exclusive {ι : Type} (s : Finset ι)
    (x : ι → ℝ) (h : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → x i * x j = 0) :
    (∑ i ∈ s, x i)^2 = ∑ i ∈ s, (x i)^2 := by
  rw [sq, Finset.sum_mul]
  refine Finset.sum_congr rfl ?_
  intro i hi
  rw [Finset.mul_sum, Finset.sum_eq_single_of_mem i hi, sq]
  exact fun j hj hji => h i hi j hj (Ne.symm hji)

theorem bonebond_short
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    let f := (d+2*l)/6
    2*k+2*l-2*u+6.01 < -53.96 ∧
    2*k+3*l-f-2*u+6.01 < -55.13 ∧
    3*k/2+4*l-f-2*u+6.01 < -64.13 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem bonebond_tail
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    let f := (d+2*l)/6
    2*k+2*l-2*u < -59.97 ∧
    2*k+3*l-f-2*u+23.5/6 < -57.22 ∧
    3*k/2+4*l-f-2*u+23.5/2 < -58.39 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem bonebond_load
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    d+k-x < 6.001 ∧ k+11.4 < 51.42 ∧ 53.7+2*l-u < -5.29 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bonebond_outer
#print axioms B33.bonebond_exclusive
#print axioms B33.bonebond_short
#print axioms B33.bonebond_tail
#print axioms B33.bonebond_load
