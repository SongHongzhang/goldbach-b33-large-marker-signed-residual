import Mathlib

namespace B33

theorem bmelpair_split {G : Type} [CommMonoid G] (χ : G →* ℂ) (h w k : G) :
    χ (h^2*k*w) = χ h ^ 2 * χ k * χ w := by
  rw [map_mul, map_mul, map_pow]

theorem bmelpair_cancel (a b u x y : ℤ) (eq : a*(x*y) = b*(u*(y-x)))
    (d r s : ℤ) (hu : u = d*r) (hp : x*y = d*s)
    (hd : d ≠ 0) (hc : IsCoprime r s) : r ∣ a := by
  have h : a*s = r*(b*(y-x)) := by
    apply mul_left_cancel₀ hd
    rw [hu, hp] at eq
    linear_combination eq
  exact hc.dvd_of_dvd_mul_right ⟨_, h⟩

theorem bmelpair_factor (a b x y : ℤ) (h : a * (x*y) = b*(y-x)) :
    (a*x-b)*(a*y+b) = -b^2 := by
  linear_combination a*h

theorem bmelpair_interpolate (m q k d z : ℝ) (hz : 0 ≤ z) (hq : 0 ≤ q)
    (h : z*d^3 ≤ m*k^2) (g : z ≤ q*d) :
    z^4 ≤ m*k^2*q^3 := by
  calc
    z^4 = z*z^3 := by ring
    _ ≤ z*(q*d)^3 := by gcongr
    _ = z*d^3*q^3 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right h (by positivity)

theorem bmelpair_norm (h k l m : ℝ) (a : h ≠ 0) (b : k ≠ 0) (c : l ≠ 0) :
    l^4*(m*h^2*k^2) / (h*k^2*l^2)^2 = m/k^2 := by
  field_simp

theorem bmelpair_window (s x y z a c g : ℝ) (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001) (hs : 53.3 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    p+52.8-2*k < -0.19 ∧ p+52.8/4+3*x/4-l/2-5*k/2 < -0.19 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bmelpair_split
#print axioms B33.bmelpair_cancel
#print axioms B33.bmelpair_factor
#print axioms B33.bmelpair_interpolate
#print axioms B33.bmelpair_norm
#print axioms B33.bmelpair_window
