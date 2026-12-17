import Mathlib

namespace B33

theorem bmetfi_weight (c w z : ℝ) (hc : 0 < c) (h : c ≤ w) :
    c*(z^2/w) ≤ z^2 := by
  rw [← mul_div_assoc, div_le_iff₀ (by linarith : 0 < w), mul_comm c]
  exact mul_le_mul_of_nonneg_left h (sq_nonneg _)

theorem bmetfi_big (r w z : ℝ) (hr : 0 < r) (hw : r ≤ w) (hz : 0 ≤ z) :
    r^2*(z/w) ≤ r*z := by
  rw [← mul_div_assoc, div_le_iff₀ (by linarith : 0 < w)]
  nlinarith [mul_le_mul_of_nonneg_left hw (mul_nonneg hr.le hz)]

theorem bmetfi_sparse (x y : ℝ) :
    (x-y)^2 ≤ 2*x^2+2*y^2 := by
  nlinarith [sq_nonneg (x+y)]

theorem bmetfi_energy (h l k q t m : ℝ)
    (hh : 0 < h) (hl : 0 < l) (hk : 0 < k)
    (hq : 0 < q) (ht : 0 < t) (hm : 0 < m) :
    (l^2/(q*t))^2*(h^4*l^4/m)*(m*k^2) = (h^2*l^4*k/(q*t))^2 ∧
    h^2*l^4*k/q*(h*k/q)^2/(k*(h*k/q)^2*l^4)^2 = q/(l^4*k^3) ∧
    k*l^4*(h*k/q)^4/(k*(h*k/q)^2*l^4)^2 = 1/(k*l^4) := by
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

theorem bmetfi_range (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p+249/10-4*l+x-3*k < -2/25 ∧
    2*p+249/10-4*l-k < -5 ∧
    p+(249/10-4*l+x-3*k)/2 < -1/25 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bmetfi_weight
#print axioms B33.bmetfi_big
#print axioms B33.bmetfi_sparse
#print axioms B33.bmetfi_energy
#print axioms B33.bmetfi_range
