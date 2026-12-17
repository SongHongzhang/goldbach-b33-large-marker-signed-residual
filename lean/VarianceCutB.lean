import Mathlib

namespace B33

theorem bvrcut_frame (n x y a : ℝ) (hn : 0 ≤ n) (hx : x^2 ≤ n*y) (hb : y ≤ a) :
    x^2 ≤ n*a := hx.trans (by gcongr)

theorem bvrcut_trace (n k z : ℝ) :
    (n^2)^6 * k * (n*z)^4 = n^15 * (n*k) * z^4 := by ring

theorem bvrcut_scale (n k y : ℝ) (hn : 0 < n) (hk : 0 < k) :
    n^12*k*(k*n^2*y)^4/(k*n^2)^10 = y^4/k^5 := by field_simp

theorem bvrcut_indices (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let p := 2*s-x-8*a-6*c-2*g
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    let d := h+k+2*l-x
    let e := d+2*l+k+(x-h)/2
    let f := 2*d+k/2+x/2-l
    4*p-2*d-4*k+e < -9/10 ∧
    4*p-2*d-4*k+f < -44/100 ∧
    p-k/2-d/3 < -23/10 ∧
    p-5*k/6 < -6 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem bvrcut_absorb (y e c k : ℝ) (hy : 0 < y) (hk : 0 < k)
    (h : k^5*(y-e)^10 ≤ c*y^4) (he : 2*e ≤ y) :
    k^5*y^6 ≤ 2^10*c := by
  have h1 : (y/2)^10 ≤ (y-e)^10 := by
    gcongr
    linarith
  apply le_of_mul_le_mul_right _ (show 0 < y^4 by positivity)
  linarith [mul_le_mul_of_nonneg_left h1 (show 0 ≤ k^5 by positivity)]

end B33

#print axioms B33.bvrcut_frame
#print axioms B33.bvrcut_trace
#print axioms B33.bvrcut_scale
#print axioms B33.bvrcut_indices
#print axioms B33.bvrcut_absorb
