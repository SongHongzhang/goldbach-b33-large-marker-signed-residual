import Mathlib

namespace B33

/-- Change the common denominator for two different gcds. -/
theorem common_scale {g₁ g₂ a b l z n : ℤ}
    (ha : a*g₁ = l) (hb : b*g₂ = l) (hn : z*l = n) (hl : 0 < l)
    (r s : ℤ) :
    (z*a*g₁ = n ∧ z*b*g₂ = n) ∧
    (a*r-b*s = 0 ↔ g₂*r = g₁*s) := by
  refine ⟨⟨by rw [mul_assoc,ha,hn],by rw [mul_assoc,hb,hn]⟩, ?_⟩
  have he : (g₁*g₂)*(a*r-b*s) = l*(g₂*r-g₁*s) := by
    linear_combination g₂*r*ha - g₁*s*hb
  have h₁ : g₁ ≠ 0 := by intro h; rw [h,mul_zero] at ha; omega
  have h₂ : g₂ ≠ 0 := by intro h; rw [h,mul_zero] at hb; omega
  rw [← sub_eq_zero (a := g₂*r), ← mul_eq_zero_iff_left (mul_ne_zero h₁ h₂),
    he, mul_eq_zero_iff_left hl.ne']

/-- The multiplicities of two ordered six-factor decompositions are
    bounded by those of a thirty-six-factor decomposition, locally. -/
theorem pair_six_step (k : ℕ) :
    (k+6)^2 ≤ (k+1)*(k+36) := by nlinarith

/-- The weighted dyadic diagonal costs at most a constant times H. -/
theorem diagonal_shell {H V : ℝ} (hh : 0 < H) (hv : 0 < V) :
    V * (min 1 (H/V))^2 ≤ H := by
  rcases le_total V H with h|h
  · rw [min_eq_left ((one_le_div hv).mpr h),one_pow,mul_one]
    exact h
  · rw [min_eq_right ((div_le_one hv).mpr h),sq, ← mul_assoc,
      mul_div_cancel₀ _ hv.ne']
    exact mul_le_of_le_one_right hh.le ((div_le_one hv).mpr h)

/-- The nonzero frequencies may now involve the lcm of two distinct gcds. -/
theorem mixed_budget {p q d j g l : ℝ}
    (hp : q ≤ p) (hq : 7/16 ≤ q) (hw : p+q ≤ 1)
    (hg : 0 ≤ g) (hl : l ≤ 2*g)
    (hd : d+g ≤ 1/16) (hj : j+g ≤ 1/16) :
    let θ : ℝ := 7/32
    let w := p+q
    let u := d+j
    let h := w+u+g-1
    let v := u+h+(l-g)
    let m := max v (2*u)
    let cost := 2*u+3*h-(4+4*h-2*w)
    cost + θ*(1-l+v) + max (q+2*j+m+(p+2*d)) (1-l+v+2*u) ≤ -13/128 ∧
    cost + q+2*j+2*θ*(w+d)+(1-θ)*m+(1-2*θ)*(p+2*d) ≤ -13/128 ∧
    cost + 2*p+v+2*d ≤ -3/8 := by
  dsimp
  rw [add_max, max_le_iff]
  rcases le_total (d+j+(p+q+(d+j)+g-1)+(l-g)) (2*(d+j)) with h|h
  · rw [max_eq_right h]
    exact ⟨⟨by linarith,by linarith⟩,by linarith,by linarith⟩
  · rw [max_eq_left h]
    exact ⟨⟨by linarith,by linarith⟩,by linarith,by linarith⟩

end B33

#print axioms B33.common_scale
#print axioms B33.pair_six_step
#print axioms B33.diagonal_shell
#print axioms B33.mixed_budget
