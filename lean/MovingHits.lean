import Mathlib
namespace B33
open Finset

theorem mesh_hit {l r a b t : ℝ}
    (ht : l ≤ t ∧ t ≤ r)
    (hm : ¬ (a ≤ t ∧ t ≤ b)) :
    (l ≤ t ∧ t ≤ a) ∨ (b ≤ t ∧ t ≤ r) := by
  by_cases h : a ≤ t
  · exact .inr ⟨le_of_not_ge (fun k => hm ⟨h,k⟩), ht.2⟩
  · exact .inl ⟨ht.1, le_of_not_ge h⟩

theorem mesh_modulus {d t a : ℕ} (hd : d ∣ a) (ht : t ∣ a) :
    Nat.lcm d t ∣ a ∧ Nat.gcd d t * Nat.lcm d t = d*t :=
  ⟨Nat.lcm_dvd hd ht, Nat.gcd_mul_lcm d t⟩

theorem mesh_spacing {a h x y m δ : ℝ} (ha : 0 < a)
    (hx : a ≤ x) (hy : y ≤ a*(1+δ)) (hm : (m-1)*h ≤ y-x) :
    m*h/a ≤ δ + h/a := by
  rw [← sub_le_iff_le_add, ← sub_div, div_le_iff₀ ha]
  linarith

theorem mesh_cost {ι : Type*} (s : Finset ι) (u : ι → ℝ) {d a δ : ℝ}
    (hd : 0 < d) (ha : 0 < a)
    (h : ∀ i ∈ s, u i ≤ δ+d/a) :
    (∑ i ∈ s, u i)/d ≤ (s.card : ℝ)*(δ/d + 1/a) := by
  have e := sum_le_card_nsmul s u (δ+d/a) h
  rw [nsmul_eq_mul] at e
  refine (div_le_div_of_nonneg_right e hd.le).trans_eq ?_
  field_simp

#print axioms mesh_hit
#print axioms mesh_modulus
#print axioms mesh_spacing
#print axioms mesh_cost
end B33
