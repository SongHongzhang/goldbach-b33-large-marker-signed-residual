import Mathlib

namespace B33

theorem po_pair (i j h k x : ℂ) :
    (j+x+2*h)+(i-x+2*k) = i+j+2*(h+k) := by ring

theorem po_same (i j h k x : ℂ) :
    (j+x+2*h)+(i+x+2*k) = i+j+2*(h+k)+2*x := by ring

theorem po_parity (m r : ℕ) :
    (-1:ℂ)^(m+2*r) = (-1)^m := by
  rw [pow_add, pow_mul]
  norm_num

theorem po_zero (a : ℂ) (m r : ℕ) (h : (-1:ℂ)^(m+2*r+1)*a = (-1)^m*a) :
    a = 0 := by
  rw [pow_succ, po_parity] at h
  have hb : (-1:ℂ)^m * a = 0 := by linear_combination -h / 2
  exact (mul_eq_zero.mp hb).resolve_left (by simp)

theorem po_left (q z b : ℚ) (h : z=q+0.14) :
    q*b-z*b = -0.14*b := by rw [h]; ring

theorem po_tail (c : ℚ) (hc : 0 ≤ c) :
    ∃ k : ℕ, 0.14 * (k:ℚ) > c := by
  obtain ⟨k,hk⟩ := exists_nat_gt (8*c)
  exact ⟨k, by linarith⟩

end B33

#print axioms B33.po_pair
#print axioms B33.po_same
#print axioms B33.po_parity
#print axioms B33.po_zero
#print axioms B33.po_left
#print axioms B33.po_tail
