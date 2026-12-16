import Mathlib

namespace B33

theorem bwaaz_gradient (u v w f g h : ℝ) (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hf : f = v*w) (hg : g = u*w) (hh : h = u*v) :
    0 < f ∧ 0 < g ∧ 0 < h := by
  rw [hf, hg, hh]
  exact ⟨mul_pos hv hw, mul_pos hu hw, mul_pos hu hv⟩

theorem bwaaz_integrate (d z t : ℚ) (ha : d+z ≤ 54.739)
    (hb : 2*d+z ≤ 106.96) (ht : 111.9999 ≤ t) :
    2*d+z ≤ 106.96 ∧ 4*d+4*z-t < 106.957 ∧
    d+z+53.3 < t ∧ d+1.5*z-t < -29.89 - d/2 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bwaaz_decay (d z t : ℚ) (hd : 0 ≤ d) (ha : d+z ≤ 54.739)
    (ht : 111.9999 ≤ t) :
    d+1.5*z-t < -29.89 ∧ d+z-47.99999-29.89 < -23 := by
  constructor <;> linarith

theorem bwaaz_normalize (Y T P u h : ℝ) (hT : T ≠ 0) (hP : P ≠ 0)
    (hh : h ≠ 0) (hY : Y ≠ 0) (hp : P*u*h = T) :
    (Y^6/P)/Y^3/h = u*Y^3/T := by
  field_simp
  grind

theorem bwaaz_separate (Z W d f T : ℝ) (hd : 0 < d) (hf : 0 < f)
    (ha : 2*Z*d*f < T/2) (hb : 2*W*f*d < T/2) (ht : 0 < T) :
    2*Z/T + 2*W/T < 1/(d*f) := by
  rw [← add_div, div_lt_div_iff₀ ht (mul_pos hd hf)]
  linarith

theorem bwaaz_switch (d : ℚ) :
    (54.739-d ≤ 106.96-2*d ↔ d ≤ 52.221) := by
  constructor <;> intro <;> linarith

end B33

#print axioms B33.bwaaz_gradient
#print axioms B33.bwaaz_integrate
#print axioms B33.bwaaz_decay
#print axioms B33.bwaaz_normalize
#print axioms B33.bwaaz_separate
#print axioms B33.bwaaz_switch
