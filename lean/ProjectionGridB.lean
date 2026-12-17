import Mathlib

namespace B33

theorem bpgdz_coord {F : Type*} [Field F] (a b x y u v : F)
    (h : a*x+y = a*u+v) (k : b*x+y = b*u+v) (hn : a ≠ b) :
    x = u ∧ y = v := by
  have e : x = u := by
    apply mul_left_cancel₀ (sub_ne_zero.mpr hn)
    linear_combination h - k
  exact ⟨e, by rw [e] at h; exact add_left_cancel h⟩

theorem bpgdz_triples (n : ℕ) :
    n^3 ≤ 5*(n*(n-1)*(n-2))+4*n := by
  by_cases h : n ≤ 2
  · interval_cases n <;> decide
  obtain ⟨k, rfl⟩ : ∃ k, n = k+3 := ⟨n-3, by omega⟩
  rw [show k+3-1 = k+2 by omega, show k+3-2 = k+1 by omega]
  ring_nf
  omega

theorem bpgdz_loss (x y z : ℝ) (hx : 0 < x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h : x^3 ≤ x^2*y+x*z^2) : x ≤ y+z := by
  by_contra! he
  have k : z < x := by linarith
  nlinarith [mul_lt_mul_of_pos_left he (sq_pos_of_pos hx),
    mul_le_mul_of_nonneg_left (show z^2 ≤ x*z by nlinarith) hx.le]

theorem bpgdz_middle (a b r : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : r ≤ a) (k : r ≤ b) : r ≤ Real.sqrt (a*b) := by
  by_cases hr : 0 ≤ r
  · exact (Real.le_sqrt hr (mul_nonneg ha hb)).2 (by rw [sq]; exact mul_le_mul h k hr ha)
  · exact (le_of_not_ge hr).trans (Real.sqrt_nonneg _)

theorem bpgdz_weights (j n d : ℝ) :
    (j^2*n)*(j*n)^2 = j^4*n^3 ∧
    (j^2*n)^2*d = (j*n)^2*j^2*d ∧
    j^6*n^4*d = (j^2*n)^2*(j*n)^2*d := by
  constructor
  · ring
  constructor <;> ring

theorem bpgdz_gain (s : ℝ) (lo : 5599/100 ≤ s) :
    80 + 5*22/4 < (170:ℝ) ∧
    3*(129-2*s) + (4*s-149) + 31 < 170 ∧
    5*(4*s-149)/4 ≤ 3*(4*s-149)/2 - 22/8 ∧
    3*((4*s-149)/2 + (129-2*s) + 22/8 - 61/2)/4 = 321/16 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bpgdz_coord
#print axioms B33.bpgdz_triples
#print axioms B33.bpgdz_loss
#print axioms B33.bpgdz_middle
#print axioms B33.bpgdz_weights
#print axioms B33.bpgdz_gain
