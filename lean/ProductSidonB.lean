import Mathlib

namespace B33

theorem bprodsid_slots (m s b : ℕ) (h : m ≤ 8) (hk : 5 ≤ s+b)
    (ha : s+2*b ≤ m) : 2 ≤ s := by omega

theorem bprodsid_sides (a b c d : ℕ) (ha : a+2*b ≤ 4) (hc : c+2*d ≤ 4)
    (h : 5 ≤ a+b+c+d) : 2 ≤ a ∨ 2 ≤ c := by omega

theorem bprodsid_root {F : Type} [Field F] (x y : F)
    (h : x^2 = y^2) : x = y ∨ x = -y := by
  have hp : (x-y)*(x+y) = 0 := by linear_combination h
  rcases mul_eq_zero.mp hp with g | g
  · left
    exact sub_eq_zero.mp g
  · right
    exact eq_neg_of_add_eq_zero_left g

theorem bprodsid_weight {ι : Type} (s : Finset ι) (z : ι → ℂ) (r : ℕ)
    (hr : s.card ≤ r) :
    (∑ i ∈ s, ‖z i‖)^2 ≤ (r : ℝ) * ∑ i ∈ s, ‖z i‖^2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) (fun i => ‖z i‖)
  simp only [one_mul, one_pow, Finset.sum_const, nsmul_eq_mul, mul_one] at h
  exact h.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast hr) (by positivity))

theorem bprodsid_budget (d t x : ℝ)
    (hd : 45.8 < d) (ht : t < 10.61) (hx : 84.99999 ≤ x) :
    0.1 + 4*t - d < -3 ∧ 0.1+8*t-x < -0.019 ∧
    x - 5000 * (x - (0.1 + 8*t)) < -10 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bprodsid_five (m : ℝ) (h : 10.2 ≤ m) :
    85-10*m < -16 ∧ 85-51-8*m < -47 := by
  constructor <;> linarith

end B33

#print axioms B33.bprodsid_slots
#print axioms B33.bprodsid_sides
#print axioms B33.bprodsid_root
#print axioms B33.bprodsid_weight
#print axioms B33.bprodsid_budget
#print axioms B33.bprodsid_five
