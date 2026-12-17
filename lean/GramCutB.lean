import Mathlib

namespace B33

theorem browcube_weight (r a : ℝ) (hr : 0 < r) (ha : 0 ≤ a) :
    1 ≤ 1+a/r ∧ a/(1+a/r) ≤ r := by
  have h : 0 ≤ a/r := div_nonneg ha hr.le
  constructor
  · linarith
  · rw [div_le_iff₀ (by positivity : 0 < 1+a/r), mul_add, mul_one,
      mul_div_cancel₀ a hr.ne']
    linarith

theorem browcube_rows {ι : Type*} (s : Finset ι) (d : ι → ℝ)
    (r : ℝ) (hd : ∀ i ∈ s, 0 ≤ d i) (hr : ∀ i ∈ s, d i ≤ r) :
    ∑ i ∈ s, (d i)^2 ≤ r*∑ i ∈ s, d i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => by
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hr i hi) (hd i hi)

theorem browcube_scale (q h k l b : ℝ) (hq : 0 < q) (hh : 0 < h) (hk : 0 < k)
    (hl : 0 < l) (hb : 0 < b) :
    let n := h*l^2
    let u := h*k^3*l^2/(q*b)
    let c := k*(h*k/q)^2*l^4
    n*u = q*c/b ∧ u^2/(h^2*k^4*l^4/q/n) = h*k^2*l^2/(q*b^2) := by
  dsimp
  constructor <;> field_simp

theorem browcube_window (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let t := d+3*k+2*l-x-p
    let n := d+2*l
    let e := 2*d+4*l+k+11
    let f := 2*d+4*k+4*l-x
    2*e-n-4*t < -1/5 ∧ 6*f-5*n-12*t < -7 ∧
    2*t-(f-n) > 139/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.browcube_weight
#print axioms B33.browcube_rows
#print axioms B33.browcube_scale
#print axioms B33.browcube_window
