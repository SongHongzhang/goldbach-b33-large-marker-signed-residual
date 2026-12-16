import Mathlib

namespace B33

open Finset

theorem band_det {a b c d s u j : ℤ} (hj : IsCoprime u j)
    (ha : j ∣ u*a - s*b) (hc : j ∣ u*c - s*d) :
    j ∣ a*d - c*b := by
  apply hj.symm.dvd_of_dvd_mul_left
  rw [show u * (a*d - c*b) = (u*a-s*b)*d - (u*c-s*d)*b by ring]
  exact dvd_sub (dvd_mul_of_dvd_left ha d) (dvd_mul_of_dvd_left hc b)

theorem band_pair {x y d e n h : ℝ}
    (hx : 1 ≤ x) (hxy : x ≤ y) (hy : y ≤ n)
    (hd : 1 ≤ d) (he : 1 ≤ e) (hh : 0 ≤ h) :
    (1+x^2/d)*(1+h*y^2/e)/(x*y) ≤ 2 + h*n + h*n^2/(d*e) := by
  have hxp : 0 < x := by linarith
  have hyp : 0 < y := by linarith
  have hdp : 0 < d := by linarith
  have hep : 0 < e := by linarith
  have hy1 : 1 ≤ y := hx.trans hxy
  calc
    _ = 1/(x*y) + x/(d*y) + h*y/(x*e) + h*(x*y)/(d*e) := by
      field_simp
      ring
    _ ≤ 1 + 1 + h*n + h*n^2/(d*e) := by
      have hu : x*y ≤ n^2 := by rw [sq]; exact mul_le_mul (hxy.trans hy) hy hyp.le (hyp.le.trans hy)
      have hv : 1 ≤ x*e := one_le_mul_of_one_le_of_one_le hx he
      have ha : 1/(x*y) ≤ 1 := (div_le_one (by positivity)).mpr
        (one_le_mul_of_one_le_of_one_le hx hy1)
      have hb : x/(d*y) ≤ 1 := (div_le_one (by positivity)).mpr
        (hxy.trans (le_mul_of_one_le_left hyp.le hd))
      have hc : h*y/(x*e) ≤ h*n :=
        (div_le_self (by positivity) hv).trans (by gcongr)
      gcongr
    _ = _ := by ring

theorem band_equal {l v a b s u : ℤ} (hs : s ≠ 0)
    (hl : s*l = u*a) (hv : s*v = u*b) : l*b = a*v := by
  apply mul_left_cancel₀ hs
  linear_combination b * hl - a * hv

theorem band_exponents :
    (128 : ℝ)-22-36.4-42.5 < 37 ∧
    (128 : ℝ)-36.4-107+14*11.38-107 ≤ 36.93 ∧
    (64 : ℝ)-2*27.1 < 37 ∧
    (37 : ℝ)+2*11.38-32+40+53.5-112 = 9.26 := by
  norm_num

#print axioms band_det
#print axioms band_pair
#print axioms band_equal
#print axioms band_exponents
end B33
