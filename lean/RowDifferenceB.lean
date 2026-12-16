import Mathlib

namespace B33

theorem brdfz_same {F : Type*} [Field F] {a b c d : F} (ha : a ≠ 0) (hb : b ≠ 0)
    (hc : c ≠ 0) (hd : d ≠ 0) (h : a⁻¹-b⁻¹ = c⁻¹-d⁻¹) :
    (b-a)*c*d = (d-c)*a*b := by
  field_simp at h
  linear_combination h

theorem brdfz_pair {F : Type*} [Field F] {a b : F} (h : a⁻¹-b⁻¹ = 0) :
    a = b := inv_injective (sub_eq_zero.mp h)

theorem brdfz_det (a b c d x y z w : ℤ) :
    (a*x+c*y)*(b*z+d*w)-(a*z+c*w)*(b*x+d*y) =
    (a*d-b*c)*(x*w-y*z) := by ring

theorem brdfz_scale (s : ℝ) (hl : 55.99 ≤ s) (hu : s ≤ 56) :
    let a := 129-2*s
    let t := 2*s-107
    4*a-85 < -16 ∧ -a < -11 ∧ 2*t-11 ≤ -1 ∧
    2*a-2*t-23.9 ≥ 0.1 ∧ 2*a-8*t = 1114-20*s ∧
    2*a-4*t = 686-12*s := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem brdfz_fourth (a t δ : ℝ) :
    (2*a*(3/4)+(2*a-8*t-δ)/4)/2 = a-t-δ/8 := by ring

theorem brdfz_local (h k p : ℕ) (hk : h ≤ k) :
    h % p = k % p ↔ p ∣ k-h := by
  rw [← Nat.ModEq, Nat.modEq_iff_dvd' hk]

end B33

#print axioms B33.brdfz_same
#print axioms B33.brdfz_pair
#print axioms B33.brdfz_det
#print axioms B33.brdfz_scale
#print axioms B33.brdfz_fourth
#print axioms B33.brdfz_local
