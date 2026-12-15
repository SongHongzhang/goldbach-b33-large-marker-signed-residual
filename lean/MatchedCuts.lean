import Mathlib

namespace B33

theorem mc_pair_log :
    Real.log 2 < 1 ∧ 1 < Real.log 3 := by
  exact ⟨(Real.log_lt_iff_lt_exp (by norm_num)).mpr Real.exp_one_gt_two,
    (Real.lt_log_iff_exp_lt (by norm_num)).mpr Real.exp_one_lt_three⟩

theorem mc_pair_root (z : ℝ) (hz : z = 1/(1+Real.exp 1)) :
    1/4 < z ∧ z < 1/3 ∧ Real.log ((1-z)/z) = 1 := by
  have h := Real.exp_one_gt_two
  have h' := Real.exp_one_lt_three
  have hp : 0 < 1+Real.exp 1 := by linarith
  rw [hz]
  refine ⟨(lt_div_iff₀ hp).mpr (by linarith), (div_lt_iff₀ hp).mpr (by linarith), ?_⟩
  have e : (1-1/(1+Real.exp 1))/(1/(1+Real.exp 1)) = Real.exp 1 := by
    field_simp
    ring
  rw [e, Real.log_exp]

theorem mc_triple_bounds :
    1 < (Real.log 3)^2 ∧ (1-3*(6/25:ℝ))^2/(2*(6/25:ℝ)^2) < 1 ∧
    3/8+3/8+(1/8:ℝ) < 1 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  nlinarith [mc_pair_log.2]

theorem mc_pair_original {x a : ℝ} (hx : 0.1381 < x)
    (h : x-a < 0.08555) : x/3 < a := by linarith

theorem mc_triple_original {x a : ℝ} (hx : 0.2006 < x)
    (h : x-a < 0.14805) : 6*x/25 < a := by linarith

theorem mc_pair_small {x a : ℝ} (hx : 0.1381 < x ∧ x < 0.14805)
    (ha : x/4 < a) (hs : a ≤ 0.05255) :
    0.08555 < x-a ∧ x-a < 0.1381 := by constructor <;> linarith

theorem mc_triple_small {x a : ℝ} (hx : 0.2006 < x ∧ x < 0.21055)
    (ha : x/8 < a) (hs : a ≤ 0.05255) :
    0.14805 < x-a ∧ x-a < 0.2006 := by constructor <;> linarith

theorem mc_survivor {a b c : ℝ} (ha : 0.05255 < a) (hb : 0.05255 < b)
    (hc : 0.05255 < c) (h : a+b+c < 0.21055)
    (h₁ : a < 0.08555 ∨ 0.1381 < a)
    (h₂ : b+c < 0.08555 ∨ 0.1381 < b+c)
    (h₃ : b+c < 0.14805 ∨ 0.2006 < b+c) :
    a < 0.08555 ∧ 0.1381 < b+c ∧ b+c < 0.14805 := by
  constructor
  · rcases h₁ with h₁|h₁ <;> linarith
  constructor
  · rcases h₂ with h₂|h₂ <;> linarith
  · rcases h₃ with h₃|h₃ <;> linarith

theorem mc_pair_survivor {a b : ℝ} (hb : 0.05255 < b) (h : a+b < 0.14805)
    (h₁ : a < 0.08555 ∨ 0.1381 < a) : a < 0.08555 := by
  rcases h₁ with h₁|h₁ <;> linarith

theorem mc_interpolate {a b : ℝ} (ha : 1 < a) (hb : b < 1) :
    0 < (1-b)/(a-b) ∧ (1-b)/(a-b) < 1 ∧
    (1-b)/(a-b)*a+(1-(1-b)/(a-b))*b = 1 := by
  have h : 0 < a-b := by linarith
  refine ⟨div_pos (by linarith) h, (div_lt_iff₀ h).mpr (by linarith), ?_⟩
  field_simp
  ring

end B33

#print axioms B33.mc_pair_log
#print axioms B33.mc_pair_root
#print axioms B33.mc_triple_bounds
#print axioms B33.mc_pair_original
#print axioms B33.mc_triple_original
#print axioms B33.mc_pair_small
#print axioms B33.mc_triple_small
#print axioms B33.mc_survivor
#print axioms B33.mc_pair_survivor
#print axioms B33.mc_interpolate
