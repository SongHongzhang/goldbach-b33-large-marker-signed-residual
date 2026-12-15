import Mathlib

namespace B33

theorem rd_kernel {x L : ℝ} (hl : 0 < L) (hx : 0 ≤ x)
    (hu : x ≤ 0.00995*L) :
    0 ≤ 1/(L/16-x)-16/L ∧ 1/(L/16-x)-16/L ≤ 305*x/L^2 := by
  have hp : 0 < L/16-x := by linarith
  have he : 1/(L/16-x)-16/L = 16*x/((L/16-x)*L) := by
    generalize hy : L/16-x = y at hp ⊢
    field_simp
    linarith
  rw [he]
  constructor
  · positivity
  · rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h : 16*L ≤ 305*(L/16-x) := by linarith
    convert mul_le_mul_of_nonneg_right h (show 0 ≤ x*L by positivity) using 1 <;> ring

theorem rd_pair {u v : ℝ} (hu : 0 < u) (hv : 0 < v) :
    (u+v)/(2*u*v) = (1/u+1/v)/2 := by field_simp; ring

theorem rd_triple {u v w : ℝ} (hu : 0 < u) (hv : 0 < v) (hw : 0 < w) :
    2*(u+v+w)/(6*u*v*w) = (1/(u*v)+1/(v*w)+1/(u*w))/3 := by
  field_simp
  ring

theorem rd_pair_range {x z : ℝ} (hx : 0.1381 < x ∧ x < 0.14805)
    (ha : z < 0.08555) (hb : x-z < 0.08555) :
    0.05255 < z ∧ 0.05255 < x-z ∧ 0.08555-(x-0.08555) < 0.033 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem rd_triple_range {x z : ℝ} (hx : 0.2006 < x ∧ x < 0.21055)
    (ha : 0.1381 < x-z ∧ x-z < 0.14805) :
    0.05255 < z ∧ z < 0.07245 ∧ (x-0.1381)-(x-0.14805) = 0.00995 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem rd_positive :
    (0.033:ℝ)/0.05255 < 0.63 ∧ ((0.00995:ℝ)/0.05255)^2 < 0.036 ∧
    (0.0625:ℝ) - 0.05255 = 0.00995 ∧ 1/(0.0625:ℝ)^2 = 256 := by norm_num

theorem rd_interior :
    (0.577:ℝ)+0.508 < 1.0855 ∧ (0.577:ℝ)-0.508 > 0.06255 ∧
    (0.288:ℝ)+0.289 = 0.577 ∧ (0.508:ℝ)-0.142 > 0.2631 ∧
    (0.1381:ℝ) < 0.142 ∧ (0.142:ℝ) < 0.14805 := by norm_num

theorem rd_square (m s x e : ℝ) :
    m*s*(16*x+e)^2 - 256*m*s*x^2 = m*s*(32*x*e+e^2) := by ring

end B33

#print axioms B33.rd_kernel
#print axioms B33.rd_pair
#print axioms B33.rd_triple
#print axioms B33.rd_pair_range
#print axioms B33.rd_triple_range
#print axioms B33.rd_positive
#print axioms B33.rd_interior
#print axioms B33.rd_square
