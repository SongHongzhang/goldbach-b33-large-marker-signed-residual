import Mathlib

namespace B33

/-- Allow both crossed pairs to have common prime factors. -/
theorem four_gcd {A B D E : ℕ} :
    (A*E).gcd (B*D) ∣ (A.gcd B * A.gcd D) * (E.gcd B * E.gcd D) := by
  refine dvd_trans (Nat.gcd_mul_left_dvd_mul_gcd _ _ _) (Nat.mul_dvd_mul ?_ ?_)
  · rw [Nat.gcd_comm A (B*D), Nat.gcd_comm A B, Nat.gcd_comm A D]
    exact Nat.gcd_mul_left_dvd_mul_gcd _ _ _
  · rw [Nat.gcd_comm E (B*D), Nat.gcd_comm E B, Nat.gcd_comm E D]
    exact Nat.gcd_mul_left_dvd_mul_gcd _ _ _

/-- The averaging variable u may share factors with d. -/
theorem moving_gcd_bound (X d u : ℕ) (hd : 0 < d) (hu : 0 < u) :
    X.gcd (d*u) ≤ d * X.gcd u := by
  have hs : X.gcd (d*u) ∣ d * X.gcd u := by
    rw [Nat.gcd_comm X (d*u), Nat.gcd_comm X u]
    exact dvd_trans (Nat.gcd_mul_left_dvd_mul_gcd _ _ _)
      (Nat.mul_dvd_mul (Nat.gcd_dvd_left _ _) dvd_rfl)
  exact Nat.le_of_dvd (Nat.mul_pos hd (Nat.gcd_pos_of_pos_right X hu)) hs

theorem inner_budget {q i j t : ℝ} (hq : 7/16 ≤ q) (hq' : q < 1/2)
    (hi' : i ≤ 1/16) (hj' : j ≤ 1/16)
    (ht : 0 < t) (ht' : t ≤ 1/16) (ha : 2*q+6*t < 41/32) :
    let θ : ℝ := 7/32
    let w := 2*q
    let h := w+i+j+t-1
    let y := i+j+2*t
    let r := 2*t+2*i
    let s := 2*t+2*j
    let v := h+y+t
    let m := r+s
    let E := 2*(h+y)-2*(w+2*y)
    let F := E+θ+max 0 (θ*v-h)
    h < y ∧ v < m ∧ 0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r < 0 ∧ F+1+v+r+s < 0 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(q+r) < 0 ∧
    E+2*q+v+r < 0 := by
  dsimp
  refine ⟨by linarith,by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
    simp only [add_max, max_add, max_lt_iff] <;> constructor <;> linarith

/-- A common interior point for the new and old short ranges. -/
theorem inner_join {σ : ℝ} (hl : 7/16 < σ) (hu : σ < 221/448) :
    ∃ b : ℝ, 0 < b ∧ b < 1/16 ∧ 2*σ+6*b < 41/32 ∧
      2*σ+1/16 < 1+b ∧ 4*σ+6*(1/16) < 77/32 ∧ 2*σ+6*(1/16) < 47/32 := by
  refine ⟨((2*σ-15/16)+(41/32-2*σ)/6)/2,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem inner_wedge {α q : ℝ} (hq : 7/16 ≤ q) (hu : q ≤ 0.49)
    (hp : α+q ≤ 1.002) :
    5*α/2+q < 31/16 ∧ 3*α+10*q < 103/16 ∧ 160*α+312*q < 237 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.four_gcd
#print axioms B33.moving_gcd_bound
#print axioms B33.inner_budget
#print axioms B33.inner_join
#print axioms B33.inner_wedge
