import Mathlib

namespace B33

theorem bcrossslot_shift {G : Type} [AddCommGroup G] (a b c d : G) :
    a+b=c+d ↔ b-d=c-a := by
  constructor <;> intro h
  · rw [sub_eq_sub_iff_add_eq_add]
    simpa [add_comm, add_left_comm, add_assoc] using h
  · rw [sub_eq_sub_iff_add_eq_add] at h
    simpa [add_comm, add_left_comm, add_assoc] using h

theorem bcrossslot_permute {ι : Type} [Fintype ι] (f : ι → ℂ)
    (p : Equiv.Perm ι) (u : ι → ℂ) (h : ∀ i, ‖u i‖ = 1) :
    ∑ i, ‖u i * f (p i)‖^2 = ∑ i, ‖f i‖^2 := by
  simp only [norm_mul, h, one_mul]
  exact Equiv.sum_comp p (fun i => ‖f i‖^2)

theorem bcrossslot_cut {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (b : ι → κ) (v : ι → ℂ) :
    ∑ j, ∑ i, ‖if b i = j then v i else 0‖^2 = ∑ i, ‖v i‖^2 := by
  rw [Finset.sum_comm]
  simp [apply_ite]

theorem bcrossslot_axis {ι κ : Type} (p : ι → Equiv.Perm κ) (b : ι) (a d : κ) :
    p b a = p b d ↔ a=d := (p b).injective.eq_iff

theorem bcrossslot_input {ι : Type} [Fintype ι] (v w : ι → ℝ) (C : ℝ)
    (h : ∀ j, v j ≤ C * w j) :
    ∑ j, v j ≤ C * ∑ j, w j := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun j _ => h j)

end B33

#print axioms B33.bcrossslot_shift
#print axioms B33.bcrossslot_permute
#print axioms B33.bcrossslot_cut
#print axioms B33.bcrossslot_axis
#print axioms B33.bcrossslot_input
