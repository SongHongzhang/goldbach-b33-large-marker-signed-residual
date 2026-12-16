import Mathlib

namespace B33

theorem bcarz_scale (w s : ℚ) :
    s-48+2*w+(53.5-s+(5-s/2-w)/2)/2 =
      -20+3*s/8+7*w/4 := by ring

theorem bcarz_range (s : ℚ) (hl : 47 ≤ s) (hu : s ≤ 53) :
    107-s+22 < 107 ∧ 1.5*(s-16+0.04)-42.5 < 22 ∧
    -22 ≤ 5-s/2-0.04 ∧
    (96+8-(107-s)-11)/2-(s-16+0.04)-11 < 5-s/2-0.04 ∧
    -20+3*s/8+7*0.04/4 ≤ -0.055 ∧
    s-48+2*0.04-11/2 ≤ -0.42 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem bcarz_pair (m n j k : ℕ) (hj : j ∣ m*n) (hk : k ∣ m*n)
    (h : j.Coprime k) : j*k ∣ m*n := h.mul_dvd_of_dvd_of_dvd hj hk

theorem bcarz_triangle (s u w f : ℝ) (hu : 0 ≤ u) (hw : 0 ≤ w)
    (h : s ≤ f) : u*w*s ≤ u*w*f :=
  mul_le_mul_of_nonneg_left h (by positivity)

theorem bcarz_tail (t p f z : ℝ) (ht : 0 ≤ t) (hp : p ≤ t)
    (hf : f^2 ≤ t) (hz : 1 ≤ z) :
    p*z^3+f^2*z^6 ≤ 2*t*z^6 := by
  have a : 0 ≤ z := by linarith
  have b : z^3 ≤ z^6 := pow_le_pow_right₀ hz (by decide)
  nlinarith [mul_le_mul_of_nonneg_left b ht,
    mul_le_mul_of_nonneg_right hp (pow_nonneg a 3),
    mul_le_mul_of_nonneg_right hf (pow_nonneg a 6)]

theorem bcarz_cut :
    2*(53:ℚ)+0.04 < 112 ∧ (53-53.5 : ℚ)+7*0.04/2 < -0.35 ∧
    (47-48 : ℚ)+0.04 < -0.9 := by norm_num

end B33

#print axioms B33.bcarz_scale
#print axioms B33.bcarz_range
#print axioms B33.bcarz_pair
#print axioms B33.bcarz_triangle
#print axioms B33.bcarz_tail
#print axioms B33.bcarz_cut
