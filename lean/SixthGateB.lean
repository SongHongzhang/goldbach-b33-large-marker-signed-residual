import Mathlib

namespace B33

theorem bsixgt_holder (n t : ℝ) (hn : n ≠ 0) : (n*t)^6 = (n^2)^5 * (t^6/n^4) := by
  field_simp

theorem bsixgt_scale (q h k l : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) :
    q^2*k/(h*k^2*l^2)^2 = 1/(k*(h*k*l^2/q)^2) := by
  field_simp

theorem bsixgt_range (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let p := 2*s-x-8*a-6*c-2*g
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    let d := h+k+2*l-x
    12 < d ∧ 0 < h+k-x ∧ 231/100 < k/2+d/3-p ∧
    p+137/60-k/2-d/3 < -1/40 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem bsixgt_powers : (40:ℝ)/2+28/4 = 27 ∧
    (40:ℝ)/2+28/3-27 = 7/3 ∧ 3*(40:ℝ)+4*28=232 := by norm_num

theorem bsixgt_pair (n a b : ℝ) (hn : 0 < n) (hb : a^2 ≤ n*b) :
    (a^2/n) ≤ b := by rw [div_le_iff₀ hn]; linarith

end B33

#print axioms B33.bsixgt_holder
#print axioms B33.bsixgt_scale
#print axioms B33.bsixgt_range
#print axioms B33.bsixgt_powers
#print axioms B33.bsixgt_pair
