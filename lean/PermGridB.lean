import Mathlib

namespace B33

theorem bpermgrid_rows {ι : Type} [Fintype ι] (T : ι → ι → ℝ)
    (h : ∀ i, ∑ j, T i j = 1) (p q : Equiv.Perm ι) (a b : ι) :
    ∑ j, (T a (p j) + T b (q j)) = 2 := by
  rw [Finset.sum_add_distrib, Equiv.sum_comp p (T a), Equiv.sum_comp q (T b), h, h]
  norm_num

theorem bpermgrid_main (t a b : ℝ) (ht : 0 ≤ t) (ha : 3/4 ≤ a) (hb : 3/4 ≤ b) :
    1 ≤ 2*a*b*(1+t) := by
  have h : 9/16 ≤ a*b := by nlinarith
  nlinarith

theorem bpermgrid_orth {ι : Type} [Fintype ι] (w : ι → ℂ) (r : ℝ)
    (h : ∑ j, w j = (r : ℂ)) :
    (∑ j, ∑ k, w j * (starRingEnd ℂ) (w k)) = (r : ℂ)^2 := by
  simp_rw [← Finset.mul_sum, ← map_sum, ← Finset.sum_mul, h, Complex.conj_ofReal, sq]

theorem bpermgrid_slot {ι : Type} (p : Equiv.Perm ι) (x y : ι) :
    p x = p y ↔ x = y := p.injective.eq_iff

theorem bpermgrid_coeff (x y : ℝ) : 0 ≤ x*x + y*y := by nlinarith [sq_nonneg x, sq_nonneg y]

end B33

#print axioms B33.bpermgrid_rows
#print axioms B33.bpermgrid_main
#print axioms B33.bpermgrid_orth
#print axioms B33.bpermgrid_slot
#print axioms B33.bpermgrid_coeff
