import Mathlib

namespace B33

theorem row_reduce {C X f m D i : ℤ} (hD : D ∣ C)
    (hi : IsCoprime i C) :
    D*i ∣ C*(X-f*m) ↔ i ∣ X-f*m := by
  constructor
  · intro h
    exact hi.dvd_of_dvd_mul_left (dvd_trans (dvd_mul_left i D) h)
  · exact fun h => mul_dvd_mul hD h

theorem row_common {g X Y r s m : ℤ}
    (ha : g ∣ X-r*m) (hb : g ∣ Y-s*m) :
    g ∣ r*Y-s*X := by
  convert dvd_sub (dvd_mul_of_dvd_right hb r) (dvd_mul_of_dvd_right ha s) using 1
  ring

theorem row_nonzero {C E t u n r s X Y : ℤ}
    (ht : t = C*r) (hu : u = E*s) (hx : n = C*X) (hy : n = E*Y)
    (hn : n ≠ 0) (hne : t ≠ u) : r*Y - s*X ≠ 0 := by
  have h : C*E*(r*Y-s*X) = (t-u)*n := by
    rw [ht, hu]
    linear_combination -r*C*hy + s*E*hx
  intro hz
  exact mul_ne_zero (sub_ne_zero.mpr hne) hn (by rw [← h, hz, mul_zero])

theorem row_band {l d g r k : ℝ} (hl : 0.001915 ≤ l) (hu : l ≤ 0.010)
    (hd : d ≤ 0.0005) (hg : g ≤ 0.0005)
    (hk : 0.9 ≤ k) (hr : k*(1/16-l) < r) :
    0.000915 ≤ l-d-g ∧ 0.04725 < r ∧ d+g < r := by
  have hb : 0.04725 < r := by nlinarith
  constructor
  · linarith
  exact ⟨hb, by linarith⟩

theorem row_interval {m b q n t : ℝ} (ht : 0 < t) :
    q*b < n-t*m ↔ m < (n-q*b)/t := by
  rw [lt_div_iff₀ ht]
  constructor <;> intro h <;> nlinarith

#print axioms row_reduce
#print axioms row_common
#print axioms row_nonzero
#print axioms row_band
#print axioms row_interval
end B33
