import Mathlib

namespace B33

theorem lg_eliminate (a b c d e f i j : ℤ) :
    (a*e-d*b)*i - (c*e-f*b) =
      e*(a*i-b*j-c)-b*(d*i-e*j-f) ∧
    (a*e-d*b)*j - (c*d-f*a) =
      d*(a*i-b*j-c)-a*(d*i-e*j-f) := by
  constructor <;> ring

theorem lg_mod {p a b c d e f i j : ℤ} (h : p ∣ a*i-b*j-c)
    (h' : p ∣ d*i-e*j-f) :
    p ∣ (a*e-d*b)*i - (c*e-f*b) ∧ p ∣ (a*e-d*b)*j - (c*d-f*a) := by
  rw [(lg_eliminate a b c d e f i j).1, (lg_eliminate a b c d e f i j).2]
  exact ⟨dvd_sub (dvd_mul_of_dvd_right h _) (dvd_mul_of_dvd_right h' _),
    dvd_sub (dvd_mul_of_dvd_right h _) (dvd_mul_of_dvd_right h' _)⟩

theorem lg_fiber {s V d : ℝ} (hs : 0 < s) (hv : s ≤ V)
    (hd : 0 < d) (ha : d ≤ s*V) :
    (1+2*s*V/d)*(1+2*V/s) ≤ 9*V^2/d := by
  have h₁ : 1 ≤ s*V/d := (one_le_div hd).mpr ha
  have h₂ : 1 ≤ V/s := (one_le_div hs).mpr hv
  calc
    _ ≤ (3*(s*V/d))*(3*(V/s)) := by
      rw [show 2*s*V/d=2*(s*V/d) by ring, show 2*V/s=2*(V/s) by ring]
      apply mul_le_mul <;> linarith
    _ = _ := by field_simp; ring

theorem lg_line {z : ℝ} (hz : 1/8 ≤ z) :
    let x := 1/3-z
    z+2*x+6/5*(13/24)+max 0 (5*x-1)/5 ≤ 29/24-1/120 := by
  dsimp only
  rcases max_choice (0:ℝ) (5*(1/3-z)-1) with h | h <;> rw [h] <;> linarith

theorem lg_axes {z : ℝ} (hz : 1/8 ≤ z) :
    1/3-z < 0.30 ∧ 2/3-z ≤ 13/24 := by constructor <;> linarith

theorem lg_balance :
    (2*(13/24:ℝ)+1/8 = 29/24) ∧ (2*(35/48:ℝ)+13/24 = 2) ∧
    (2*(35/48:ℝ)-2*(2/3) = 1/8) ∧ (13/24:ℝ) = 2*(13/48) := by norm_num

theorem lg_plane {Z D V L : ℝ} (h : Z*D=V^2) :
    Z*(L^2*D) = L^2*V^2 := by linear_combination L^2*h

theorem lg_layer {x y a b : ℝ} (ha : x ≤ a) (hb : y ≤ b)
    (h : 2*a ≤ x+y) : a ≤ b := by linarith

end B33
#print axioms B33.lg_eliminate
#print axioms B33.lg_mod
#print axioms B33.lg_fiber
#print axioms B33.lg_line
#print axioms B33.lg_axes
#print axioms B33.lg_balance
#print axioms B33.lg_plane
#print axioms B33.lg_layer
