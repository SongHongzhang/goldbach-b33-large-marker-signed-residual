import Mathlib

namespace B33

/-- Coprimalities left after removing g₁ from y and g₂ from R. -/
theorem completion_units {s W t r g₂ : ℕ} :
    Nat.Coprime (g₂*(s*W)) t ∧ Nat.Coprime (s*W) r ↔
    Nat.Coprime (g₂*s) t ∧ Nat.Coprime W t ∧ Nat.Coprime (s*W) r := by
  simp only [Nat.coprime_mul_iff_left]
  tauto

theorem completion_gcd {g₁ g₂ s W t r : ℕ} (ht : Nat.Coprime (g₂*s) t)
    (hw : Nat.Coprime W t) (hr : Nat.Coprime (s*W) r) :
    let x := (g₁*g₂)*(s*W)
    Nat.gcd x (g₁*t) = g₁ ∧ Nat.gcd x (g₁*t*(g₂*r)) = g₁*g₂ := by
  dsimp
  have h := (completion_units.mpr ⟨ht, hw, hr⟩).1
  constructor
  · rw [mul_assoc, Nat.gcd_mul_left, h.gcd_eq_one, mul_one]
  · have h' : Nat.Coprime (s*W) (t*r) := by
      rw [Nat.coprime_mul_iff_right]
      exact ⟨(Nat.coprime_mul_iff_left.mp h).2, hr⟩
    rw [mul_mul_mul_comm g₁ t g₂ r, Nat.gcd_mul_left, h'.gcd_eq_one, mul_one]

theorem completion_scales {s B t C z : ℝ} (hs : 0 < s) (hb : 0 < B)
    (ht : 0 < t) (hc : 0 < C) (hz : 0 < z) :
    let m := s*B/C
    let h := s*B*t*C/z
    m*h*z = (s*B)^2*t ∧ m*h/(s*t)=s*B^2/z := by
  dsimp
  constructor <;> field_simp

theorem completion_range {α ρ ξ i ω l : ℝ}
    (hq : 0.5 < ρ) (ho : ρ ≤ α) (h : α+ρ ≤ 1.0468)
    (hd : ξ ≤ 1/16) (hi : 0 ≤ i) (hj : i ≤ 1/16)
    (hw : 0.23436 ≤ ω) (hu : ω ≤ α-0.23436) (hl₀ : 0 ≤ l) (hl : l ≤ 0.04685) :
    let A := α+ξ
    let Y := l+i
    let κ := A-ω+Y
    let m := A-(ρ-l)
    let H := A+ρ+i-1
    κ ≤ 0.48429 ∧ 2*m-κ ≤ -0.03141 ∧ 2*H-κ ≤ -0.01576 ∧
      m+H-κ = A+ω-1 ∧ A+ω-1 ≤ -0.07826 ∧ ρ+i ≤ 0.5859 ∧ 0.45315 < ρ-l := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem completion_budget {A Y R ω : ℝ} (h : A-ω+Y ≤ 0.48429) :
    let κ := A-ω+Y
    let H := A+Y+R-1
    let m := A-R
    κ+R-H+Y/2+(m+H)/2-1+(0.5-κ)/2 = (κ-0.5)/2 ∧
      (κ-0.5)/2 ≤ -0.007855 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.completion_units
#print axioms B33.completion_gcd
#print axioms B33.completion_scales
#print axioms B33.completion_range
#print axioms B33.completion_budget
