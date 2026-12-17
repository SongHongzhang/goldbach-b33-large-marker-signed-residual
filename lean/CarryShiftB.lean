import Mathlib

namespace B33

theorem bchsz_digits (Y D m n b c x y : ℤ) :
    (D*m+b)*Y+x + ((D*n+c)*Y+y) = (m+n)*(D*Y)+(b+c)*Y+(x+y) := by ring

theorem bchsz_carry (Y x y : ℤ) (a : 0 ≤ x) (b : x < Y) (c : 0 ≤ y) (d : y < Y) :
    x+y = (x+y)%Y ∨ x+y = (x+y)%Y + Y := by
  by_cases h : x+y < Y
  · left
    rw [Int.emod_eq_of_lt (by omega) h]
  · right
    have t := Int.emod_eq_of_lt (a := x+y-Y) (b := Y) (by omega) (by omega)
    rw [Int.sub_emod_right] at t
    omega

theorem bchsz_pole {F : Type*} [Field F] (R S k t a z : F) :
    R*(1/(t*a)-1/k)+S*(1/(t*z)-k/(t^2*a*z)) =
    S/(t*z)-R/k+(R/t-S*k/(t^2*z))/a := by
  simp only [div_eq_mul_inv, mul_inv_rev]
  ring

theorem bchsz_degenerate {F : Type*} [Field F] (u v k t z : F)
    (hu : u ≠ 0) (hv : v ≠ 0) (ht : t ≠ 0) (hz : z ≠ 0) :
    (v/u)/t-(u/v)*k/(t^2*z) = 0 ↔ t*v^2*z = u^2*k := by
  rw [sub_eq_zero]
  field_simp

theorem bchsz_size (s : ℝ) (lo : 5599/100 ≤ s) (hi : s ≤ 56) :
    let k := s-16
    let y := 3*k-85-1/2
    let p := 4*k-85
    k-y-1/2 = 85-2*k ∧ 3*k-85-p ≤ -3999/100 ∧ k-1/2 ≤ 85/2-3 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bchsz_digits
#print axioms B33.bchsz_carry
#print axioms B33.bchsz_pole
#print axioms B33.bchsz_degenerate
#print axioms B33.bchsz_size
