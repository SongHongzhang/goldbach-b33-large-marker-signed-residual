import Mathlib

namespace B33

theorem baffrec_factor (a b d k l q z : ℤ)
    (h : d*k*l - a*l - b*k = z*q) :
    (d*k-a)*(d*l-b) = a*b+d*z*q := by
  linear_combination d*h

theorem baffrec_unique {F : Type*} [Field F] (x y : F)
    (hx : x ≠ 0) (hy : y ≠ 0) (a b : F) (hb : b ≠ 0)
    (h : a+b/x = a+b/y) : x = y := by
  have h1 := add_left_cancel h
  rw [div_eq_div_iff hx hy] at h1
  exact (mul_left_cancel₀ hb h1).symm

theorem baffrec_expand {F : Type*} [Field F] (x y u v k l r : F) :
    (x/k + x⁻¹/r) - (y/k + y⁻¹/r) - (u/l + u⁻¹/r) + (v/l + v⁻¹/r) =
      (x-y)/k + (v-u)/l + (x⁻¹-y⁻¹-u⁻¹+v⁻¹)/r := by
  simp only [div_eq_mul_inv]
  ring

theorem baffrec_cut (k q : ℝ) :
    2*((q-k)/3)+2*k-q = (4*k-q)/3 ∧
    k-(q-k)/3 = (4*k-q)/3 := by
  constructor <;> ring

theorem baffrec_power (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p-k + (k-x)/3 + 9/10 < -3/50 ∧
    2*p-k-2*l + 9/10 < -7 ∧
    (27:ℚ)*2-40+(40-85)/3 = -1 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem baffrec_big (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let r := x+3*y-z-2*a-c-g
    2*p-k + (k-x)/3 + 129/10 - 2*r < -3/50 ∧
    2*p-k-2*l + 129/10 - 2*r < -7 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.baffrec_factor
#print axioms B33.baffrec_unique
#print axioms B33.baffrec_expand
#print axioms B33.baffrec_cut
#print axioms B33.baffrec_power
#print axioms B33.baffrec_big
