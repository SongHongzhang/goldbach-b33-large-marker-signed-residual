import Mathlib

namespace B33

theorem bmelsv_twist {G : Type} [CommGroup G] (χ ν : G →* ℂˣ) (h w t : G) :
    ((χ (h^2*w))⁻¹ * (χ (h^2*t) * ν (h^2*t))) =
      χ (t/w) * (ν h ^ 2 * ν t) := by
  simp only [map_mul, map_pow, map_div]
  simp only [div_eq_mul_inv, mul_inv_rev]
  group
  ac_rfl

theorem bmelsv_split (u v : ℝ) (hu : 0 ≤ u) (_hv : 0 ≤ v) :
    (1 + u^2) * v^2 ≤ (v + u*v)^2 := by
  nlinarith [mul_nonneg hu (sq_nonneg v)]

theorem bmelsv_mix (a b r z : ℝ) (ha : 0 ≤ a) (_hb : 0 ≤ b)
    (hr : 0 ≤ r) (_hz : 0 ≤ z) (h : z^2 ≤ (1 + a)*r)
    (s : ℝ) (hs : 0 ≤ s) (hsb : s ≤ b) :
    (z*s)^2 ≤ r*(s^2 + a*b^2) := by
  calc
    (z*s)^2 = z^2*s^2 := by ring
    _ ≤ ((1+a)*r)*s^2 := mul_le_mul_of_nonneg_right h (sq_nonneg _)
    _ = r*(s^2 + a*s^2) := by ring
    _ ≤ _ := by gcongr

theorem bmelsv_gram (m k z v : ℝ) (_hm : 0 ≤ m)
    (h : v ≤ m*k^2 + m*z) (a : ℝ) (ht : z^4 ≤ m^3*a)
    (hv : m*k^2 ≤ v) :
    (v-m*k^2)^4 ≤ m^7*a := by
  calc
    _ ≤ (m*z)^4 := by gcongr; linarith
    _ = m^4*z^4 := by ring
    _ ≤ m^4*(m^3*a) := mul_le_mul_of_nonneg_left ht (by positivity)
    _ = _ := by ring

theorem bmelsv_window (s x y z a c g : ℝ)
    (hx : 84.99999 ≤ x) (hX : x ≤ 85.00001)
    (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001) (hZ : 111.9999 ≤ z)
    (hY : y ≤ 11) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let m : ℝ := 25.5
    2*x-4*k > 9.95 ∧ p+m/2-k < -0.05 ∧ p+7*m/8+x/8-3*k/2 < -0.05 ∧
      p+3*m/4-x/4-k/2-l/2 < -0.05 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bmelsv_twist
#print axioms B33.bmelsv_split
#print axioms B33.bmelsv_mix
#print axioms B33.bmelsv_gram
#print axioms B33.bmelsv_window
