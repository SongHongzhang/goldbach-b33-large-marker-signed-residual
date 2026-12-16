import Mathlib

namespace B33

theorem tr_energy {e : ℝ} (hl : 4*(9/13:ℝ)-1 ≤ e)
    (hu : e ≤ max (9/13+2*(10/13)-2*(4/13)) (3*(9/13)-4/13)) :
    e = 23/13 := by
  rcases le_max_iff.mp hu with h|h <;> linarith

theorem tr_exponents {m y z : ℝ} (hl : 2/13 < m) (hu : m < 5/26)
    (hy : y = 3/13-m) (hz : z = 1-m) :
    0 < y ∧ 10/13+y = z ∧ 2/3 < z ∧ z < 1 ∧
    1+9/13+2*z-4/13 < 3+y ∧
    3*z-2+3*(1+9/13)/2+(2*m-4/13) = 3+y ∧
    3*m-1/2 < 2*m-4/13 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem tr_repetition {h m d : ℝ} :
    min m (d-h) + m + max 0 (h+m-d) ≤ 2*m := by
  rcases le_total (h+m) d with l|l
  · rw [min_eq_left (by linarith), max_eq_left (by linarith)]
    linarith
  · rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    linarith

theorem tr_uniform {a b c u v w : ℝ} (hb : b ≤ 1)
    (ha : a ≤ c) (hu : u+a/2 ≤ 0) (hv : v+b/2 ≤ 0) (hw : w+c/2 ≤ 0) :
    a+b-1+u+v+w ≤ -1/2 := by
  linarith

theorem tr_layers {a b c u v w : ℝ} (ha : a ≤ c) (hb : b ≤ c)
    (hu : u+a/2 ≤ 0) (hv : v+b/2 ≤ 0) (hw : w+c/2 ≤ 0)
    (hu' : 4*u+a ≤ -8/13) (hv' : 4*v+b ≤ -8/13) (hw' : 4*w+c ≤ -8/13)
    (hs : -4/13 ≤ (a+b)/2+u+v+w) :
    a = 8/13 ∧ b = 8/13 ∧ c = 8/13 ∧ u = -4/13 ∧ v = -4/13 ∧ w = -4/13 := by
  have h₁ : c ≤ 8/13 := by linarith
  have h₂ : 8/13 ≤ a+b-c := by linarith
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem tr_shift {q b c r s t d : ℤ} (h : q ∣ r*b + s*c + t) (hi : q ∣ b*d-1) :
    q ∣ r + s*(c*d) + t*d := by
  obtain ⟨a,ha⟩ := h
  obtain ⟨j,hj⟩ := hi
  use a*d-r*j
  linear_combination d*ha-r*hj

end B33
#print axioms B33.tr_energy
#print axioms B33.tr_exponents
#print axioms B33.tr_repetition
#print axioms B33.tr_uniform
#print axioms B33.tr_layers
#print axioms B33.tr_shift
