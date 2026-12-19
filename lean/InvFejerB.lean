import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem binvfejer_conic {𝕜 : Type*} [Field 𝕜] (u v t : 𝕜)
    (hu : u ≠ 0) : (u+v^2*t/u)^2-4*v^2*t=(u-v^2*t/u)^2 := by
  field_simp
  ring

theorem binvfejer_root {𝕜 : Type*} [Field 𝕜] (x t z : 𝕜)
    (hx : x ≠ 0) : x + t/x = z ↔ x^2-z*x+t=0 := by
  field_simp
  rw [show x * (x-z)+t=x^2+t-x*z by ring, sub_eq_zero]

theorem binvfejer_scale {𝕜 : Type*} [Field 𝕜] (a y t s : 𝕜)
    (hy : y ≠ 0) : s*y+a*t/y=s*y+a*t*s/(s*y) ∨ s=0 := by
  by_cases hs : s=0
  · exact Or.inr hs
  · left
    field_simp

theorem binvfejer_energy (q r : ℝ) (hr : r ≠ 0) :
    q*(q*(1+2*((r-1)*r*(2*r-1)/6)/r^2)-r^2)-(q-r)^2 =
    q^2*((2*r^2+1)/(3*r)-1)-q*r^2+2*q*r-r^2 := by
  field_simp
  ring

theorem binvfejer_floor (x y : ℝ) (hx : 0 ≤ x)
    (hy : |y| ≤ 1) : x ≤ x+1-y ∧ x+1-y ≤ x+2 ∧ 0 ≤ x+1-y := by
  obtain ⟨h, h'⟩ := abs_le.mp hy
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem binvfejer_gap (x : ℝ) (h : 84.99999 ≤ x) :
    39.49+3+x/2 < x ∧ 3+2*x < 3*x := by
  constructor <;> linarith

end B33

#print axioms B33.binvfejer_conic
#print axioms B33.binvfejer_root
#print axioms B33.binvfejer_scale
#print axioms B33.binvfejer_energy
#print axioms B33.binvfejer_floor
#print axioms B33.binvfejer_gap
