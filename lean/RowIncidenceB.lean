import Mathlib

namespace B33

theorem browinc_gram {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (D : ι → κ → ℝ) (x : ι → ℝ) :
    (∑ j ∈ t, (∑ i ∈ s, D i j * x i)^2) =
    ∑ i ∈ s, ∑ k ∈ s, (∑ j ∈ t, D i j * D k j) * (x i*x k) := by
  simp only [sq, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro k _
  refine Finset.sum_congr rfl ?_
  intros
  ring

theorem browinc_weight (n F : ℝ) :
    (n^4)*(n^2)*F^3 = n^6*F^3 := by ring

theorem browinc_tail (r m b : ℝ) (_h : 0 ≤ b)
    (hr : r ≤ b*|r-m|) (hp : 0 ≤ r) : r^2 ≤ b^2*(r-m)^2 := by
  have e := pow_le_pow_left₀ hp hr 2
  simpa only [mul_pow, sq_abs] using e

theorem browinc_hs (a v m b : ℝ) (h : a^2 ≤ v*m)
    (g : m ≤ b*a) (ha : 0 ≤ a) (hv : 0 ≤ v) :
    a ≤ v*b ∨ a = 0 := by
  by_cases hz : a = 0
  · exact Or.inr hz
  left
  by_contra! hh
  have hpos : 0 < a := lt_of_le_of_ne ha (Ne.symm hz)
  nlinarith [mul_le_mul_of_nonneg_left g hv, mul_pos hpos (sub_pos.mpr hh)]

theorem browinc_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (r : ℝ) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    let f := (d+2*l)/6
    let b := k+2*l-u+r
    let t := d/2+3*k-x-2*r
    let v := k+0.6-r
    let z' := d+2*k-x/2+0.6-2*r
    b+v-2*l-g < -0.37 ∧ b+2*v/3+z'/6-f-l-g/2+0.035 < -0.19 ∧ b+t/2-f+0.035 < -0.85 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem browinc_length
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
    let _u := d+3*k+2*l-p-x
    x-3*(k-g)+2*l < 0.21 ∧ 2*d > x ∧ k > g := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem browinc_inj {R : Type} [CommRing R] (c y z i j t : R)
    (hc : IsUnit c) (hy : y*i = 1) (hz : z*j = 1)
    (h : c*i-t = c*j-t) : y = z := by
  have hij := hc.mul_left_cancel (sub_left_inj.mp h)
  rw [hij] at hy
  calc
    y = y*(z*j) := by rw [hz, mul_one]
    _ = z*(y*j) := by ring
    _ = z := by rw [hy, mul_one]

end B33

#print axioms B33.browinc_gram
#print axioms B33.browinc_weight
#print axioms B33.browinc_tail
#print axioms B33.browinc_hs
#print axioms B33.browinc_window
#print axioms B33.browinc_length
#print axioms B33.browinc_inj
