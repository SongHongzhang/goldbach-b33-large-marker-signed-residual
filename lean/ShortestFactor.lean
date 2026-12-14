import Mathlib

namespace B33

/-- Among the three lengths, choose the shortest and keep the other two outside. -/
theorem shortest_budget {a b c d y : ℝ}
    (hb : 0.559 < a+b) (hc : 0.559 < a+c)
    (hd : 0.559 < a+d) (hp : b+c+d ≤ 1-a) (hy : y ≤ 0.5005) :
    let u := min b (min c d)
    let x := 1-a
    let h := x+y-1
    u < 0.2205 ∧ h-u < -0.0585 ∧ 2*h-y < -0.176 ∧
      (max x y + y)/2 + u - 0.8203125 < -0.0188 := by
  dsimp
  simp only [min_def, max_def]
  split_ifs <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem shortest_cut {x w k n B : ℝ} (hx : 0 < x) (hn : 0 < n) :
    B < k*w ↔ B*x/n < x*w*k/n := by
  rw [div_lt_div_iff_of_pos_right hn, mul_comm B, mul_assoc, mul_comm w k,
    mul_lt_mul_iff_right₀ hx]

theorem redundant_ends {a b c d L : ℝ}
    (hb : 0.559 < a+b) (hc : 0.559 < a+c) (hd : 0.559 < a+d)
    (hs : a+b+c+d ≤ 1) (hp : 0.59 < L) (hk : a+L ≤ 1) :
    0.3385 < a ∧ a < 0.41 ∧ 1/3 < a ∧
    0.149 < b ∧ 0.149 < c ∧ 0.149 < d ∧
    b < 0.292 ∧ c < 0.292 ∧ d < 0.292 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem left_factor_form {x y b a : ℝ}
    (hx : x+a ≤ 1) (hy : y ≤ 0.5005) (ha : 0.3385 < a)
    (hb : 0.559 < a+b) (hu : 3*b ≤ 1-a) :
    x+y-1-b ≤ -0.0585 ∧ 2*(x+y-1)-y ≤ -0.176 ∧
    (max x y+y)/2+b+max 0 (b-0.25)/2-0.8203125 ≤ -0.0188 := by
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.shortest_budget
#print axioms B33.shortest_cut
#print axioms B33.redundant_ends
#print axioms B33.left_factor_form
