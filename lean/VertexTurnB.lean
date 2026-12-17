import Mathlib

namespace B33

theorem bvtxtr_mean (n a b : ℝ) (hn : 0 < n) (h : a^2 ≤ n*b) :
    n^4*a^2/n^4 ≤ n*b := by
  rw [mul_div_cancel_left₀ _ (by positivity)]
  exact h

theorem bvtxtr_product (d e h i : ℤ) (hh : h ≠ 0) (hi : i ≠ 0) :
    (d:ℚ)/h = (e:ℚ)/i ↔ d*i=e*h := by
  rw [div_eq_div_iff (by exact_mod_cast hh) (by exact_mod_cast hi)]
  norm_cast

theorem bvtxtr_cost (q h k l : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) :
    let r := h*k/q
    (l^2*(l*k^2*q*r^2)*(q*l*k^2))/(l^2*k^2*q*r^2)^2 = (1/r)^2 := by
  dsimp
  field_simp

theorem bvtxtr_pair (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bvtxtr_domain (s x y z a c g : ℝ)
    (hx : x ≤ 8500001/100000) (hy : y ≤ 11)
    (hz : 1119999/10000 ≤ z) (hs : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    let r := h+k-x
    let d := r+2*l
    2*d-k-l < 771/100 ∧ 2*d-k-r < 1271/100 ∧
    h+l < x-20 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bvtxtr_mean
#print axioms B33.bvtxtr_product
#print axioms B33.bvtxtr_cost
#print axioms B33.bvtxtr_pair
#print axioms B33.bvtxtr_domain
