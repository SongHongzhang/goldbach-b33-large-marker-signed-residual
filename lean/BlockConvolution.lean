import Mathlib

namespace B33
open Finset

theorem bc_trim {g s : ℝ} (hg : 0.0394 < g) (hs : g ≤ 0.05255)
    (h : (0.1381 < s ∧ s < 0.14805) ∨ (0.2006 < s ∧ s < 0.21055)) :
    ((0.14805 ≤ s+g ∧ s+g ≤ 0.2006) ∨ (0.21055 ≤ s+g ∧ s+g ≤ 0.2631)) ∧
    ((0.08555 ≤ s-g ∧ s-g ≤ 0.1381) ∨ (0.14805 ≤ s-g ∧ s-g ≤ 0.2006)) := by
  rcases h with h | h <;> constructor
  · left; constructor <;> linarith
  · left; constructor <;> linarith
  · right; constructor <;> linarith
  · right; constructor <;> linarith

theorem bc_pair {g a : ℝ} (hg : 0.05255 < g) (hb : g < 0.08555)
    (h : (0.05255 < a ∧ a < 0.08555) ∨ (0.1381 < a ∧ a < 0.14805)) :
    0.08555 < a+g ∧ a+g < 0.2631 ∧ (a < 0.08555 → a+g < 0.2006) ∧
    (0.1381 < a → 0.14805 < a+g) := by
  rcases h with h | h <;> refine ⟨by linarith, by linarith, ?_, ?_⟩ <;> intro <;> linarith

theorem bc_packing (i j : ℕ) {t : ℝ}
    (hl : 0.1381*i+0.2006*j ≤ t) (hu : t ≤ 0.14805*i+0.21055*j)
    (hd : 0.507 < t) (hb : t < 0.5785) (hgap : t ≤ 0.511475 ∨ 0.56955 < t) :
    i = 4 ∧ j = 0 ∧ 0.5524 ≤ t := by
  have h1 : 13810*i+20060*j < 57850 := by
    have he : (13810:ℝ)*i+20060*j < 57850 := by linarith
    exact_mod_cast he
  have h2 : 50700 < 14805*i+21055*j := by
    have he : (50700:ℝ) < 14805*i+21055*j := by linarith
    exact_mod_cast he
  have hj : j ≤ 2 := by omega
  have hij : i = 4 ∧ j = 0 := by
    rcases hgap with h | h
    · have he : (13810:ℝ)*i+20060*j < 51148 := by linarith
      have h3 : 13810*i+20060*j < 51148 := by exact_mod_cast he
      interval_cases j <;> omega
    · have he : (56955:ℝ) < 14805*i+21055*j := by linarith
      have h3 : 56955 < 14805*i+21055*j := by exact_mod_cast he
      interval_cases j <;> omega
  refine ⟨hij.1,hij.2,?_⟩
  rw [hij.1,hij.2] at hl
  norm_num at hl
  linarith

theorem bc_collision {a b x y z : ℝ} (hx : a+x < 0.21055) (hy : b+y < 0.21055)
    (hz : z < 0.14805) : a+b+x+y+z < 0.56955 := by linarith

theorem bc_complement {p z g : ℝ} (hp : p < 0.5785) (hz : 0.2631 < z)
    (hg : 0.05255 < g) :
    p-z-g < 0.2631 ∧ p-2*z < g := by constructor <;> linarith

theorem bc_small {t : ℝ} (ht : t < 0.373375) :
    t-0.2631 < 0.1381 ∧ t-0.2631 < 2*0.1381 := by constructor <;> linarith

theorem bc_order : (6:ℚ)/2 - 24/4 = 1-4 := by norm_num

theorem bc_cut {r a : ℝ} (ha : a ≤ 0.0394) :
    (r ≤ 0.12495 ∧ 0.12495 < r+a → 0.08555 < r ∧ r ≤ 0.1381) ∧
    (r ≤ 0.24995 ∧ 0.24995 < r+a → 0.21055 < r ∧ r ≤ 0.2631) := by
  constructor <;> intro h <;> constructor <;> linarith

end B33

#print axioms B33.bc_trim
#print axioms B33.bc_pair
#print axioms B33.bc_packing
#print axioms B33.bc_collision
#print axioms B33.bc_complement
#print axioms B33.bc_small
#print axioms B33.bc_order
#print axioms B33.bc_cut
