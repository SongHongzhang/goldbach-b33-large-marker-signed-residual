import Mathlib

namespace B33

theorem wb_ratio (a b V M Y n R : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hV : 0 < V) (hM : 0 < M)
    (hY : 0 < Y) (hn : 0 < n) (hR : 0 < R) :
    a*Y*(b/a)*(n/(a*b*Y^2*M*V))/(n*R) = 1/(M*V*R*a*Y) := by
  field_simp

theorem wb_exp :
    (0.04:ℚ)+85.0001-74.6997-10.4+0.001 < -0.058 ∧
    (10.4:ℚ)-0.01-0.002+74.6997-85.0001 > 0.087 ∧
    (16.311:ℚ)+0.001-10.3 < 10.399 ∧
    (176:ℚ)+10.41+74.0002-74.6997-2*84.9999-27+0.002 < -11.28 ∧
    2*(10.4+0.001:ℚ)-27 < -6 := by norm_num

theorem wb_point (a b x : ℝ) (ha : 0 ≤ a) (hb : 0 < b) :
    x ≤ a+x^2/b + if a ≤ x ∧ x ≤ b then b else 0 := by
  have hx := div_nonneg (sq_nonneg x) hb.le
  split
  · next h => linarith [h.2]
  · next h =>
    by_cases hax : a ≤ x
    · have hxb : b < x := lt_of_not_ge (fun z => h ⟨hax,z⟩)
      have : x ≤ x^2/b := by
        apply (le_div_iff₀ hb).mpr
        nlinarith [mul_nonneg (ha.trans hax) (sub_nonneg.mpr hxb.le)]
      linarith
    · linarith

theorem wb_mass (m f s t a b : ℝ) (hb : 0 < b)
    (hm : f ≤ a*m+s/b+b*t) (ha : a*m ≤ f/4) (hs : s/b ≤ f/4) :
    f/(2*b) ≤ t := by
  apply (div_le_iff₀ (by positivity : 0 < 2*b)).mpr
  nlinarith

theorem wb_transfer (x y r : ℝ) (h : x ≤ y+r) (hx : 0 ≤ x) :
    x^2 ≤ 2*y^2+2*r^2 := by
  nlinarith [sq_nonneg (y-r),mul_nonneg (sub_nonneg.mpr h)
    (add_nonneg (hx.trans h) hx)]

theorem wb_scale (T m d : ℝ) (h : 0 < T) :
    (T^2)^2 * (m*d/T^5) = m*d/T := by field_simp

end B33

#print axioms B33.wb_ratio
#print axioms B33.wb_exp
#print axioms B33.wb_point
#print axioms B33.wb_mass
#print axioms B33.wb_transfer
#print axioms B33.wb_scale
