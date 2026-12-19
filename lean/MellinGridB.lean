import Mathlib

namespace B33

theorem bmelgrid_gauss {G : Type} [CommGroup G] (χ : G →* ℂˣ) (b x y : G) :
    (χ (b / (x*y)))⁻¹ = (χ b)⁻¹ * χ x * χ y := by
  rw [map_div, map_mul, inv_div, div_eq_mul_inv]
  ac_rfl

theorem bmelgrid_orth (m n k q : ℝ) (a : n ≠ 0) (b : k ≠ 0) (c : q ≠ 0) :
    m*(1/q)*(q*n*k^2)/(n*k^4) = m/k^2 := by field_simp

theorem bmelgrid_pair (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bmelgrid_degree {ι : Type} (s : Finset ι) (w : ι → ι → ℝ)
    (x : ι → ℝ) (d : ℝ) (hw : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ w i j)
    (hr : ∀ i ∈ s, ∑ j ∈ s, w i j ≤ d)
    (hc : ∀ j ∈ s, ∑ i ∈ s, w i j ≤ d) :
    ∑ i ∈ s, ∑ j ∈ s, w i j * (x i * x j) ≤ d * ∑ i ∈ s, x i ^ 2 := by
  have aux (f : ι → ι → ℝ) (h : ∀ i ∈ s, ∑ j ∈ s, f i j ≤ d) :
      ∑ i ∈ s, ∑ j ∈ s, f i j * x i ^ 2 ≤ d * ∑ i ∈ s, x i ^ 2 := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (h i hi) (sq_nonneg _)
  have ha := aux w hr
  have hb := aux (fun i j => w j i) hc
  rw [Finset.sum_comm] at hb
  have hh : ∑ i ∈ s, ∑ j ∈ s, w i j * (x i * x j) ≤
      ∑ i ∈ s, ∑ j ∈ s, (w i j * x i^2 + w i j * x j^2)/2 := by
    refine Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun j hj => ?_
    nlinarith [mul_nonneg (hw i hi j hj) (sq_nonneg (x i - x j))]
  simp only [← Finset.sum_div, Finset.sum_add_distrib] at hh
  linarith

theorem bmelgrid_cost (h k l q d : ℝ) (a : h ≠ 0) (b : k ≠ 0) (c : l ≠ 0) :
    d*q^2*(h*l^2*k^4)/(h*l^2*k^4)^2 = d*q^2/(h*l^2*k^4) := by field_simp

theorem bmelgrid_window (s x y z a c g : ℝ) (hx : 84.99999 ≤ x)
    (_hX : x ≤ 85.00001) (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let d := x+2*y-2*a-c-g-s
    let p := 2*s-x-8*a-6*c-2*g
    p+52.8-2*k < -0.19 ∧ p+x+20.6-52.8-2*k < -0.19 ∧
      8.8+2*x+2*p-d-2*l-4*k < -0.18 ∧
      8.8+5*x/2+2*p-3*d/2-5*k < -1.18 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bmelgrid_gauss
#print axioms B33.bmelgrid_orth
#print axioms B33.bmelgrid_pair
#print axioms B33.bmelgrid_degree
#print axioms B33.bmelgrid_cost
#print axioms B33.bmelgrid_window
