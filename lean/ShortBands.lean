import Mathlib

namespace B33

theorem short_product (x y : ℝ) {k : ℝ} (hk : 0 < k)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    min 1 (x*y/k) * (1+x*y) ≤ x*y * (1+1/k) := by
  have h := min_le_right (1:ℝ) (x*y/k)
  have h' := mul_le_mul_of_nonneg_right (min_le_left (1:ℝ) (x*y/k))
    (mul_nonneg hx hy)
  have he : x*y*(1+1/k) = x*y + x*y/k := by field_simp
  rw [he]
  linarith

theorem short_factor {k t d : ℝ} (hk : 0 < k) (ht : 0 < t) (hd : 1 ≤ d) :
    (1+d*k)*t*(1+1/k) ≤ 4*d*k*t*(max 1 (1/k))^2 := by
  have hl : 1+d*k ≤ 2*d*k*max 1 (1/k) := by
    have h1 := mul_le_mul_of_nonneg_left (le_max_left (1:ℝ) (1/k)) (show 0 ≤ d*k by nlinarith)
    have h2 := mul_le_mul_of_nonneg_left (le_max_right (1:ℝ) (1/k)) (show 0 ≤ d*k by nlinarith)
    have he : d*k*(1/k) = d := by field_simp
    linarith
  have hr : 1+1/k ≤ 2*max 1 (1/k) := by
    linarith [le_max_left (1:ℝ) (1/k), le_max_right (1:ℝ) (1/k)]
  have hd' : 0 < d := by linarith
  refine (mul_le_mul (mul_le_mul_of_nonneg_right hl ht.le) hr (by positivity)
    (by positivity)).trans ?_
  exact le_of_eq (by ring)

theorem short_saturation (h u w : ℝ) :
    h-u+max 0 (u-h-w) = max (h-u) (-w) := by
  rw [add_max, add_zero]
  congr 1
  ring

theorem short_estimate {s x y u m r w : ℝ} (hs : 1/2 ≤ s)
    (hx : x ≤ s+1/16) (hy : y ≤ s+1/16) (hu : u ≤ 1/8)
    (ha : x+y-1-u ≤ 2*s-1) (hm : 0 ≤ m) (hmr : m+r ≤ 1)
    (hw : 2*s-1 < w) (hr : 25*r ≤ 73-128*s) (hr' : 41*r ≤ 145-256*s) :
    (max x y+y)/2+3*u/2-1+max (x+y-1-u) (-w)+(r-w)/2+
      7*m/128+max 0 (m/2-2*u)/4+7*(1-m-r)/64 < 0 := by
  have hxy : max x y ≤ s+1/16 := max_le hx hy
  have h : max (x+y-1-u) (-w) ≤ 2*s-1 := max_le ha (by linarith)
  rcases max_choice (0:ℝ) (m/2-2*u) with he | he <;> rw [he] <;> linarith

theorem short_intervals :
    (2*(0.510:ℝ)-1 = 0.020) ∧
    min ((73-128*(0.510:ℝ))/25) ((145-256*0.510)/41) = 0.3088 ∧
    min ((73-128*(0.500:ℝ))/25) ((145-256*0.500)/41) = 0.36 := by
  norm_num [min_def]

#print axioms short_product
#print axioms short_factor
#print axioms short_saturation
#print axioms short_estimate
#print axioms short_intervals
end B33
