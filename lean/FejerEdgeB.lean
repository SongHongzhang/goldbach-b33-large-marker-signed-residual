import Mathlib

namespace B33

open scoped BigOperators ComplexConjugate

theorem bfjedg_positive {ι : Type*} (s : Finset ι) (z : ι → ℂ) :
    (∑ i ∈ s, ∑ j ∈ s, z i * conj (z j)) = ↑(Complex.normSq (∑ i ∈ s, z i)) := by
  rw [← Complex.mul_conj, map_sum, Finset.sum_mul]
  simp_rw [Finset.mul_sum]

theorem bfjedg_coeff (x y : ℂ) (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1)
    (w : ℝ) (hw : 0 ≤ w) :
    ‖x * conj y * (w : ℂ)‖ ≤ w := by
  rw [norm_mul,norm_mul, Complex.norm_conj,Complex.norm_real,Real.norm_eq_abs,
    abs_of_nonneg hw]
  calc
    _ ≤ 1 * 1 * w := by gcongr
    _ = _ := by ring

theorem bfjedg_major (m z : ℝ) (hm : 0 < m) (hz : 2*|z| ≤ m) :
    1/2 ≤ 1-|z|/m := by
  have h : |z|/m ≤ 1/2 := by rw [div_le_div_iff₀ hm (by norm_num : (0:ℝ)<2)]; linarith
  linarith

theorem bfjedg_norm (e j d x y : ℝ) (he : 0 < e) :
    (e*j)^4*e^4*(d*x)^3*y/e^12 = (d*j/e)^3*x^3*(j/e)*y := by
  field_simp

theorem bfjedg_budget (u : ℝ) (_hlow : 127/10 ≤ u) (_hup : u ≤ 142/10)
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let f := x-2*d-k+u
    let w := x-5*d/2
    let cost := fun v : ℝ => p-u+(v+x-2*k)/4
    d+k-u < x-6 ∧ p-u-2*l < -7 ∧
    cost f - l < -5 ∧ cost w - l < -5 ∧
    cost f + (f-k+u)/12 < -1/10 ∧ cost w + (w-k+u)/12 < -1/10 ∧
    cost f + (f-k+u+x-6*u)/12 < -1/10 ∧
    cost w + (w-k+u+x-6*u)/12 < -1/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bfjedg_positive
#print axioms B33.bfjedg_coeff
#print axioms B33.bfjedg_major
#print axioms B33.bfjedg_norm
#print axioms B33.bfjedg_budget
