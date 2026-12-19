import Mathlib

namespace B33

theorem bprodrow_cov (J a t : ℝ) (_ha : 0 < a) (h : J*a = 1)
    (ht : 0 ≤ t) (ht' : t ≤ 1/2) :
    J^2*(a^2/(1-t) - a^2) ≤ 2*t := by
  have hz : 0 < 1-t := by linarith
  rw [mul_sub, ← mul_div_assoc, ← mul_pow, h]
  field_simp
  nlinarith

theorem bprodrow_degree (J D : ℝ) (hj : 0 < J) (hd : 0 ≤ D) (hb : D ≤ J/4) :
    J + D + 4*D^2/J ≤ 2*J := by
  field_simp
  nlinarith [mul_nonneg (show 0 ≤ J-4*D by linarith) (show 0 ≤ J+D by linarith)]

theorem bprodrow_tail (r a b : ℝ) (_hb : 0 ≤ b) (hr : 0 ≤ r)
    (h : r ≤ b*|r-a|) : r^2 ≤ b^2*(r-a)^2 := by
  calc
    _ ≤ (b*|r-a|)^2 := by gcongr
    _ = _ := by rw [mul_pow, sq_abs]

theorem bprodrow_window (s x y z a c g : ℝ) (hs0 : 53.3 ≤ s)
    (hx : 84.99999 ≤ x) (_hX : x ≤ 85.00001)
    (hy : 10.99999 ≤ y) (_hY : y ≤ 11) (hz : z ≤ 112.0001) (hZ : 111.9999 ≤ z)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) (hw : 6*a+4*c+g < 5.1) :
    let k := s+x+y-z
    let l := y-a-c-g
    let d := x+2*y-2*a-c-g-s
    let p := 2*s-x-8*a-6*c-2*g
    let t := 10.25-6*a-4*c-g+max 0 (2*l+g+(x-d)/2-k)
    let j := d-t
    p+x-d-2*k+18 < -0.98 ∧ 5.14 < t ∧ t < 10.61 ∧ 40.7 < j ∧
      t+2*k-x < 5.28 ∧ p+j+x-d-2*k-g-2*l < -0.24 ∧
      p+j+x-d-2*k+(x-d)/2-k < -0.24 ∧ x-2*k < 10.41 := by
  dsimp
  rw [max_def]
  split <;> (refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith)

end B33

#print axioms B33.bprodrow_cov
#print axioms B33.bprodrow_degree
#print axioms B33.bprodrow_tail
#print axioms B33.bprodrow_window
