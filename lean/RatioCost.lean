import Mathlib

namespace B33

theorem brctz_phase {F : Type*} [Field F] (a c h t k w l r : F)
    (hh : h ≠ 0) (ht : t ≠ 0) (hk : k ≠ 0) (hw : w ≠ 0) (hl : l ≠ 0) (hr : r ≠ 0) :
    a/(t*h*l)+c/(t*h*r)-(a/(h*k)+c/(h*w)) =
    (a*(1/(t*l)-1/k)+c*(1/(t*r)-1/w))/h := by
  field_simp
  ring

theorem brctz_product {F : Type*} [Field F] (h k w t l r : F) (hh : h ≠ 0) :
    h^2*k*w = (t*h)^2*l*r ↔ k*w = t^2*l*r := by
  rw [mul_pow]
  constructor
  · intro e
    apply mul_left_cancel₀ (pow_ne_zero 2 hh)
    linear_combination e
  · intro e
    linear_combination h^2 * e

theorem brctz_large (z m : ℝ) (hm : 0 < m) (hz : m ≤ z) :
    z ≤ z^2 / m := by
  rw [le_div_iff₀ hm]
  nlinarith

theorem brctz_min (z q c : ℝ) (hq : 0 < q) (hc : 1 ≤ c)
    (hz : 0 ≤ z) (hb : z ≤ q*c^2) :
    z ≤ min z (Real.sqrt (q*z)) * c := by
  have h : 0 ≤ c := by linarith
  rw [min_mul_of_nonneg _ _ h, le_min_iff]
  refine ⟨by nlinarith, ?_⟩
  have h1 : z^2 ≤ (Real.sqrt (q*z) * c)^2 := by
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hb hz]
  nlinarith [show 0 ≤ Real.sqrt (q*z) * c by positivity]

theorem brctz_scale (s : ℚ) (hs : 54.5 ≤ s) (ht : s ≤ 56) :
    let h := 107-s
    let k := s-16
    let r := 37
    h-r ≤ 2*h-85 ∧ h-22 < r ∧
    h+r+2*k ≤ 2*h+4*k-85-3 ∧
    2*h+2*r-85+2*k ≤ 2*h+4*k-85-3 ∧
    2*(2*h-85)+8*k-85 = 2*(2*h+4*k-85)-85 ∧
    2*h+4*k-3*85 > 0 ∧ 1.5*85-h-2*k-22+(2*s-85) = s-54.5 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brctz_phase
#print axioms B33.brctz_product
#print axioms B33.brctz_large
#print axioms B33.brctz_min
#print axioms B33.brctz_scale
