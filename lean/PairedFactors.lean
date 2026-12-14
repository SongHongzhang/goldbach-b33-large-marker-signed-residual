import Mathlib

namespace B33

/-- The two gcds affect the completed and uncompleted lengths differently. -/
theorem paired_scales {P W A B c d z : ℝ}
    (hp : 0 < P) (hw : 0 < W) (ha : 0 < A) (hb : 0 < B)
    (hc : 0 < c) (hd : 0 < d) (hz : 0 < z) :
    let H := P*A*W*B/z
    let r := A^2/c
    let s := B^2/d
    let F := r*s
    let M := W*s/P
    let N := H*A*B/(c*d)
    M*N*z = (W*s)^2*r ∧ M^2/F = (W*B/(P*A))^2*c/d ∧
      N/F = H/(A*B) ∧ r*M/W^2 = (A*B)^2/(P*W*c*d) := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

theorem paired_difference (r₁ r₂ s₁ s₂ c d h₁ h₂ : ℤ) :
    h₁ * (c*r₁*r₂) * (d*s₁*s₂) * (c*r₂) * (d*s₂) -
    h₂ * (c*r₁*r₂) * (d*s₁*s₂) * (c*r₁) * (d*s₁) =
    (h₁*(r₂*s₂)-h₂*(r₁*s₁)) * ((c*r₁)*(d*s₁))*((c*r₂)*(d*s₂)) := by
  ring

theorem paired_gcd {c d H V : ℝ} (hc : 1 ≤ c) (hd : 1 ≤ d) (hh : H ≤ V) (hv : 0 < V) :
    1+H/(V/(c*d)) ≤ 2*(c*d) ∧
    -2 - (1:ℝ)/2 + 1 + 1/4 + 1/4 = -1 := by
  have hm : 1 ≤ c*d := one_le_mul_of_one_le_of_one_le hc hd
  constructor
  · rw [div_div_eq_mul_div, add_div' _ _ _ hv.ne']
    rw [div_le_iff₀ hv]
    nlinarith [mul_le_mul_of_nonneg_right hh (show 0 ≤ c*d by linarith)]
  · norm_num

theorem paired_choice {p q i j l : ℝ} (hp : p ≤ 0.5234) (hq : q ≤ 0.5234)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : 0.055 ≤ l) (hu : l ≤ 0.23436) :
    let u := if l ≤ 0.10933 then l+i+j else if l ≤ 0.17183 then l+j else l
    p+i+q+j-1+0.00003 ≤ u ∧ u ≤ 0.23436 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem paired_budget {a y u v : ℝ} (ha : a ≤ 0.5859) (hy : y ≤ 0.5859)
    (hu : u ≤ 0.23436) (hv : v ≤ u) :
    let h := a+y-1
    2*h-(y-v) ≤ -0.0079 ∧
    h+u-(a+y-u)/2+7/128+(0.5-2*u)/4+max 0 ((y-a)/2) ≤ -0.00005 := by
  dsimp
  constructor
  · linarith
  · simp only [max_def]
    split_ifs <;> linarith

theorem paired_single {a j l : ℝ} (ha : a ≤ 0.5859) (hj : j ≤ 1/16) (hl : l < 0.055) :
    1.5*a+l+j-1 < -0.0036 ∧ (0.5234:ℝ) < 8*0.066 ∧
    (0.5234:ℝ)-2*0.23436 < 0.055 ∧ (0.5234:ℝ) < 3*0.23436 ∧
    (2:ℝ)*0.055 < 0.23436 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.paired_scales
#print axioms B33.paired_difference
#print axioms B33.paired_gcd
#print axioms B33.paired_choice
#print axioms B33.paired_budget
#print axioms B33.paired_single
