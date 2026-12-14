import Mathlib

namespace B33

theorem long_spectral_budget {q i t σ b : ℝ}
    (hq : q ≤ σ) (hi : i ≤ 1/16) (ht : t ≤ b)
    (pair : (σ = 0.50095 ∧ b = 0.1269) ∨
            (σ = 0.5 ∧ b = 0.1275) ∨ (σ = 0.448 ∧ b = 0.1447)) :
    let θ : ℝ := 7/32
    let h := 2*q+i+t-1
    let y := 2*t
    let v := h+3*t-i
    h-y = 2*q+i-1-t ∧ 2*h-q < -0.08 ∧
      2*(h+y-q)+θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
        max 0 (θ*v-h) ≤ -0.0004 := by
  dsimp
  refine ⟨by ring, ?_⟩
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  rcases pair with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    simp only [max_add, add_max, max_le_iff] <;>
    repeat' first | apply And.intro | linarith

theorem long_shapes {T J H Q n : ℝ} (hj : 0 < J) (hn : 0 < n)
    (h : H = J*Q^2*T/n) :
    let Y := T^2
    let B := T^2/J
    B*J = Y ∧ B^2*J^2+H*B*J = Y^2+H*Y ∧ H*B*T = Q^2*Y^2/n := by
  dsimp
  rw [h]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

theorem long_small_difference {A D H B T N : ℝ}
    (ha : 0 < A) (hd : 0 < D) (hh : 0 < H) (hb : 0 < B)
    (ht : 0 < T) (hn : 0 ≤ N) (h : T ≤ 2*D) :
    H*(1+2*N/(A*D)) ≤ H^2*(1/H+4*(N/(H*B*T))*(B/A)) := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left h hn]

theorem long_cover {q i t : ℝ} (hq : q ≤ 0.50095) (hi : i ≤ 1/16)
    (ht : 0.06442 ≤ t) :
    4*(0.50095 : ℝ)+6*0.06442 < 153/64 ∧ 2*q-1 < 0.002 ∧
    2*q+i-1-t ≤ -0.00002 ∧ 1/16 < t := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem long_count {p q : ℝ} (hu : q ≤ 0.50095) (hp : 1.0148 < p+q) :
    1-p < 4*0.1269 ∧ (q ≤ 0.448 → 1-p < 3*0.1447) := by
  constructor
  · linarith
  · intro h
    linarith

end B33

#print axioms B33.long_shapes
#print axioms B33.long_small_difference
#print axioms B33.long_spectral_budget
#print axioms B33.long_cover
#print axioms B33.long_count
