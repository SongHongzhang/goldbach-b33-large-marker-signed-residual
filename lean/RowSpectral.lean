import Mathlib

namespace B33

/-- The product of the two dual lengths exactly compensates the modulus. -/
theorem row_scale {P W V c z : ℝ} (hp : 0 < P) (hw : 0 < W) (hv : 0 < V)
    (hc : 0 < c) (hz : 0 < z) :
    let H := P*W*V/z
    let F := V^2/c
    let M := W*F/P
    let N := H*V/c
    M*N*z = (W*F)^2 ∧ M^2/F = (W*V/P)^2/c ∧ N/F = H/V ∧
      H^2*M/W^2 = (H*V)^2/(P*W*c) := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

theorem row_difference {N B H : ℝ} (hn : 0 < N) (hb : 0 < B) (hh : 0 < H) :
    N*(H^2+B*H)*(1+H/B) = (B*H)^2*(N/(H*B))*(1+H/B)^2 := by
  field_simp
  ring

theorem row_gcd_loss {c H V : ℝ} (hc : 1 ≤ c) (hh : H ≤ V) (hv : 0 < V) :
    1+H/(V/c) ≤ 2*c ∧ -2 - (1:ℝ)/2 + 1/4 + 1 = -5/4 := by
  have h : 0 < c := by linarith
  constructor
  · rw [div_div_eq_mul_div, add_div' _ _ _ hv.ne']
    rw [div_le_iff₀ hv]
    nlinarith [mul_le_mul_of_nonneg_right hh h.le]
  · norm_num

theorem row_region {p q a : ℝ} (hlo : 7/16 ≤ q) (hp : p+q ≤ 1.0374)
    (hq : q ≤ 0.5039) (ha : a ≤ p + max 0 (2*q-1) + 0.000001) :
    a ≤ 0.59991 ∧ a+q ≤ 1.04521 ∧ 2.5*a+q ≤ 1.9373 := by
  rcases le_total 0 (2*q-1) with h|h
  · rw [max_eq_right h] at ha
    refine ⟨?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h] at ha
    refine ⟨?_,?_,?_⟩ <;> linarith

theorem row_first_type {a q j : ℝ}
    (h : (a ≤ 0.59992 ∧ a+q ≤ 1.04522 ∧ 2.5*a+q ≤ 1.93731) ∨
         (a ≤ 0.56695 ∧ q ≤ 0.50445))
    (hj : j ≤ 1/16) :
    let d := max 0.01 (a+q-1+0.00004)
    4*d < 7/16 ∧ 1.5*a+d+j ≤ 1-0.0001 ∧ a+q-d ≤ 1-0.00004 ∧
    a+q/2+2*j < 0.97 ∧ 2*a+1.5*q+j < 1.99 := by
  dsimp
  rcases h with ⟨h₁,h₂,h₃⟩|⟨h₁,h₂⟩ <;>
    rcases le_total (0.01 : ℝ) (a+q-1+0.00004) with hh|hh
  all_goals
    first | rw [max_eq_right hh] | rw [max_eq_left hh]
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem row_second_type {a q j w : ℝ}
    (h : (a+q ≤ 1.04522 ∧ q ≤ 0.5039) ∨ (a ≤ 0.56695 ∧ q ≤ 0.50445))
    (hj : j ≤ 1/16) (hw : q/2+j ≤ w) :
    let v := q+j-w
    let t := a+q+j-1
    t+v-(w+a)/2+7/128 + max 0 ((0.5-2*v)/4) +
      max 0 ((w+v-a)/2) ≤ -0.000024 := by
  dsimp
  rcases h with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;>
    simp only [max_add, add_max, max_le_iff] <;>
    repeat' first | apply And.intro | linarith

end B33

#print axioms B33.row_scale
#print axioms B33.row_difference
#print axioms B33.row_gcd_loss
#print axioms B33.row_region
#print axioms B33.row_first_type
#print axioms B33.row_second_type
