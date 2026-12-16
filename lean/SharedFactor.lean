import Mathlib

namespace B33

theorem shared_gcd_sum (B U : Finset ℕ) (d : ℕ → ℕ) (X : ℕ)
    (hd : ∀ b ∈ B, 0 < d b) (hu : ∀ u ∈ U, 0 < u) :
    ∑ b ∈ B, ∑ u ∈ U, X.gcd (d b * u) ≤
      (∑ b ∈ B, X.gcd (d b)) * (∑ u ∈ U, X.gcd u) := by
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun b hb => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun u h => ?_
  apply Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_right _ (hd b hb))
    (Nat.gcd_pos_of_pos_right _ (hu u h)))
  rw [Nat.gcd_comm X (d b * u), Nat.gcd_comm X (d b), Nat.gcd_comm X u]
  exact Nat.gcd_mul_left_dvd_mul_gcd _ _ _

theorem shared_scales {T J B W Q M : ℝ} (hb : B ≠ 0) (hw : W ≠ 0)
    (hj : J ≠ 0) (hm : M ≠ 0) (hq : Q ≠ 0) :
    let H := B*Q^2*J^2/M
    let Y := T^2*J^2
    let V := Y/W
    let D := H*V*T/B
    let A := T^2*J/(B*W)
    Q^2*V/H = M*T^2/(B*W) ∧ A*B*J = V ∧ D*(M*T)*W = Q^2*Y^2 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem moved_blocks {q i x l w : ℝ}
    (hq : q ≤ 0.510) (hi : i ≤ 1/16) (hx : 0.06058 ≤ x) (hu : x ≤ 1/16)
    (hs : (0.0051 ≤ l ∧ l ≤ 0.0152 ∧ w = 0.0251) ∨
          (0.0152 ≤ l ∧ l ≤ 0.025 ∧ w = 0.015) ∨
          (0.025 ≤ l ∧ l ≤ 0.0404 ∧ w = 0)) :
    let θ : ℝ := 7/32
    let h := 2*q-1+2*i+x
    let y := 2*x+2*i-l
    let v := h+y+x
    h-y+w ≤ -0.00018 ∧
      2*(h+y-q)-l+θ/2+(1/2-2*y)/2+max 0 (v-w-2*y)+θ*w+
        max 0 (θ*(v-w)-h) ≤ -0.0003 := by
  dsimp
  rcases hs with ⟨a,b,c⟩ | ⟨a,b,c⟩ | ⟨a,b,c⟩ <;>
    simp only [add_max, max_add, max_le_iff] <;> repeat' first | apply And.intro | linarith

theorem shared_budget {q i x l w : ℝ}
    (hq : q ≤ 0.510) (hi : i ≤ 1/16) (hx : 0.06058 ≤ x) (hu : x ≤ 1/16)
    (hl : 0 ≤ l) (hd : 4*x+6*i-4*l ≤ 0.61734)
    (hs : (l ≤ 0.0204 ∧ w = 0.02) ∨ (0.0204 ≤ l ∧ l ≤ 0.0404 ∧ w = 0)) :
    let θ : ℝ := 7/32
    let h := 2*q-1+2*i+x-l
    let y := 2*x+2*i-2*l
    let v := 2*q-1+2*y
    let b : ℝ := if y < 0.244 then θ else 0.164
    h-y+w ≤ -0.00018 ∧ 2*h-q ≤ -0.095 ∧
      2*(h+y-q)+θ/2+(1/2-2*y)/2+max 0 (v-w-2*y)+b*w+
        max 0 (θ*(v-w)-h) ≤ -0.000005 := by
  dsimp
  rcases hs with ⟨a,c⟩ | ⟨a,b,c⟩ <;> split_ifs <;>
    simp only [add_max, max_add, max_le_iff] <;> repeat' first | apply And.intro | linarith

theorem shared_prime {x i r : ℝ} (hx : x ≤ 1/16) (hi : i ≤ 1/16)
    (h : 0.61734 < 4*x+6*i-4*(i-r)) :
    0.060585 < r ∧ i-r < 0.001915 ∧ 0.61734 < 4*x+2*i+4*r := by
  refine ⟨?_,?_,?_⟩ <;> linarith

#print axioms shared_gcd_sum
#print axioms shared_scales
#print axioms moved_blocks
#print axioms shared_budget
#print axioms shared_prime
end B33
