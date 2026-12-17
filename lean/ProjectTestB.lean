import Mathlib

namespace B33

theorem bprojtest_phase {R : Type*} [CommRing R] (x y u v i r : R) :
    (x+u)*(y+v)-(x+i)*(y+r)=x*(v-r)+(u-i)*y+u*v-i*r := by ring

theorem bprojtest_unit {F : Type*} [Fintype F] [AddCommGroup F] (f : F → ℂ)
    (a : F) (w : ℂ) (hw : w ≠ 1) (h : ∀ x, f (x+a) = w*f x) :
    ∑ x, f x = 0 := by
  have hs : ∑ x, f (x+a) = ∑ x, f x :=
    Equiv.sum_comp (Equiv.addRight a) f
  simp_rw [h, ← Finset.mul_sum] at hs
  exact (mul_eq_zero.mp (show (w-1)*∑ x, f x = 0 by rw [sub_mul, one_mul, hs, sub_self])).resolve_left
    (sub_ne_zero.mpr hw)

theorem bprojtest_mean (l : ℝ) (hl : l ≠ 0) :
    l^2*(1/l^3)^2=1/l^4 ∧ l*(l/l^3)^2=1/l^3 ∧
    (l^2/l^3)^2=1/l^2 := by
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

theorem bprojtest_row (l : ℝ) (hl : 2 ≤ l) :
    (l*(l-1)/l^3)^2 ≥ 1/(4*l^2) := by
  have hp : 0 < l := by linarith
  field_simp
  nlinarith [sq_nonneg (l-2)]

theorem bprojtest_gap (b : ℝ) (hb : 0 < b) :
    b^27/(b^11)^2=b^5 ∧ b^28/(b^11)^3=1/b^5 := by
  constructor <;> field_simp

end B33

#print axioms B33.bprojtest_phase
#print axioms B33.bprojtest_unit
#print axioms B33.bprojtest_mean
#print axioms B33.bprojtest_row
#print axioms B33.bprojtest_gap
