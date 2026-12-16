import Mathlib

namespace B33

theorem cl_second {a w s : ℝ} (h : 7/6 ≤ s+a+w) (h₂ : s+a ≤ 1) :
    1/6 ≤ w := by linarith

theorem cl_short {a w s x : ℝ} (h : 7/6 ≤ s+a+w) (h₄ : s+2*a ≤ max 1 (2*x))
    (hv : s+2*w ≤ 1) : 2/3 ≤ x := by
  rcases le_max_iff.mp h₄ with ha | ha <;> linarith

theorem cl_long {a w s x k : ℝ} (hx : 5/6 ≤ x) (hx' : x ≤ 245/288)
    (hk : x+k ≤ 7/6) (h : 7/6 ≤ s+a+w) (hw : 1/6 ≤ w)
    (h₆ : s+3*w ≤ max 1 (3*k))
    (hA : s+2*a ≤ max (4/3) (x+1/2)) : False := by
  rcases le_max_iff.mp h₆ with ha | ha <;>
    rcases le_max_iff.mp hA with hb | hb <;> linarith

theorem cl_tight {a w s : ℝ} (h : 7/6 ≤ s+a+w) (hA : s+2*a ≤ 4/3)
    (hv : s+2*w ≤ 1) :
    s+2*w = 1 ∧ s+2*a = 4/3 ∧ a = w+1/6 ∧ s+a+w = 7/6 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem cl_window {w s x k : ℝ} (hx : 2/3 ≤ x) (hk : x+k ≤ 7/6)
    (hw : 1/6 ≤ w) (hw' : w ≤ 1/3) (he : s+2*w = 1)
    (h₆ : s+3*w ≤ max 1 (3*k)) :
    1/3 ≤ s ∧ s ≤ 2/3 ∧ (1+w)/3 ≤ k ∧ k ≤ 1/2 ∧
    x ≤ 5/6-w/3 ∧ x ≤ 7/9 := by
  rcases le_max_iff.mp h₆ with ha | ha
  · linarith
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem cl_square {s w k : ℝ} (hk : k < 1/2) (he : s+2*w = 1)
    (h : s+2*w ≤ 2*k ∨ s+4*w ≤ max (4/3) (1/2+2*k)) :
    min (2/3) (3/2-2*k) ≤ s ∧ 1/2 < s := by
  rcases h with ha | ha
  · linarith
  rcases le_max_iff.mp ha with hb | hb
  · exact ⟨min_le_of_left_le (by linarith), by linarith⟩
  · exact ⟨min_le_of_right_le (by linarith), by linarith⟩

theorem cl_divisor {x d : ℝ} (hx : x ≤ 7/9) (hd : 0 < d) (hd' : d < 1/9) :
    1/2+x+d/2 < 4/3 ∧ 4/3-d/3 < 4/3 ∧ 1+2*x/5 < 4/3 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem cl_index {m L D : ℕ} (hL : 0 < L) (hm : L ≤ m)
    : D ≤ (D/L + 1)*m := by
  refine le_trans ?_ (Nat.mul_le_mul_left (D/L+1) hm)
  rw [Nat.add_mul, one_mul, Nat.mul_comm (D/L)]
  have := Nat.mod_add_div D L
  have := Nat.mod_lt D hL
  omega

end B33
#print axioms B33.cl_second
#print axioms B33.cl_short
#print axioms B33.cl_long
#print axioms B33.cl_tight
#print axioms B33.cl_window
#print axioms B33.cl_square
#print axioms B33.cl_divisor
#print axioms B33.cl_index
