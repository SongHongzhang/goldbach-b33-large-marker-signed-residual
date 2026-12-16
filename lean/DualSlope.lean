import Mathlib

namespace B33

theorem dual_orth {F : Type*} [Field F] {j h b l x u v : F}
    (hj : j ≠ 0) (hh : h ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0) :
    b*l*x/(j^3*u*v) + h/j = 0 ↔ u*v = -(b*l*x)/(j^2*h) := by
  field_simp
  constructor <;> intro e <;> linear_combination e

theorem dual_factor {R : Type*} [CommRing R] (l m h t : R) :
    l*t-m*h = l*(t-h)+(l-m)*h := by ring

theorem dual_multiple {d j q l m h t k : ℤ} (hj : IsCoprime j q)
    (hd : d ∣ j) (hl : d ∣ l-m) (hh : d ∣ t-h)
    (he : l*t-m*h = k*q) : d ∣ k := by
  obtain ⟨a,b,e⟩ := hj
  have hq : d ∣ k*q := by
    rw [← he, dual_factor]
    exact dvd_add (dvd_mul_of_dvd_right hh _) (dvd_mul_of_dvd_left hl _)
  calc
    d ∣ (k*a)*j + b*(k*q) := dvd_add (dvd_mul_of_dvd_right hd _) (dvd_mul_of_dvd_right hq _)
    _ = k := by linear_combination k*e

theorem dual_primitive {a c u v d : ℤ} (hac : IsCoprime a c)
    (ha : d ∣ a*u - a*v) (hc : d ∣ c*u - c*v) : d ∣ u-v := by
  obtain ⟨i,j,e⟩ := hac
  calc
    d ∣ i*(a*u-a*v)+j*(c*u-c*v) := dvd_add (dvd_mul_of_dvd_right ha _) (dvd_mul_of_dvd_right hc _)
    _ = u-v := by linear_combination (u-v)*e

theorem dual_tally {x y j r q h n : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hr : |r-96| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hh : h ≤ r-y+0.012) (hn : |n-32| ≤ 0.0001) :
    let c := 2*(x+j+y)+q-4*r
    c+n+h < -28.98 ∧ c+n+h-j/2 < -34.48 ∧
      c+2*(n+h)-q-j/2 < -31.47 ∧ c+2*(n+h)-q+25.9 < -0.07 ∧
      c+2*(n+h)-3*q/2 < -68 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms dual_orth
#print axioms dual_factor
#print axioms dual_multiple
#print axioms dual_primitive
#print axioms dual_tally

end B33
