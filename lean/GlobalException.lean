import Mathlib

namespace B33

theorem ge_exponents :
    (2*(2/3:ℝ)+2/16+1/5+0.30-1 = 23/24) ∧
    (2/3:ℝ)+2/16 = 19/24 ∧ (1:ℝ)+1/16-0.30 = 61/80 ∧
    (2/3:ℝ)+1/16 = 35/48 := by norm_num

theorem ge_common {N R P n : ℝ} (hN : 0 < N) (hn : N ≤ n) (hn' : n ≤ 2*N)
    (hr : 0 < R) (hp : 10*N ≤ P) (hp' : P ≤ 20*N) :
    R/10 ≤ 2*n*R/P ∧ 2*n*R/P ≤ 2*R/5 := by
  have h : 0 < P := by linarith
  rw [le_div_iff₀ h, div_le_iff₀ h]
  constructor <;> nlinarith

theorem ge_corner {q j l k : ℝ} (hq : 2/3-k ≤ q) (hj : 1/16-k ≤ j)
    (hj' : j ≤ 1/16) (ha : 1/3 ≤ j+l) (hm : q+j+l ≤ 1) :
    13/48 ≤ l ∧ l ≤ 13/48+2*k := by constructor <;> linarith

theorem ge_scale {k : ℝ} (hk : k < 7/240) :
    (1:ℝ)-0.30 < 35/48-k := by linarith

theorem ge_grid (η : ℝ) :
    2*(13/48)-η-1+2*(35/48) = 1-η := by ring

theorem ge_moment (k : ℝ) :
    2*(35/48-k)+1-2 = 11/24-2*k := by ring

theorem ge_cut {E A B : ℝ} (hE : 0 ≤ E) (hA : 0 ≤ A)
    (h : E^2 ≤ A*B) : E ≤ Real.sqrt A * Real.sqrt B := by
  rw [← Real.sqrt_mul hA, ← Real.sqrt_sq hE]
  exact Real.sqrt_le_sqrt h

theorem ge_count {ι : Type*} (S : Finset ι) (T : ι → ℂ) {a b : ℝ}
    (ha : 0 < a) (ht : ∀ i ∈ S, a ≤ ‖T i‖)
    (hb : ∑ i ∈ S, ‖T i‖^2 ≤ b) :
    (S.card : ℝ) ≤ b / a^2 := by
  rw [le_div_iff₀ (sq_pos_of_pos ha)]
  have hh : ∑ _i ∈ S, a^2 ≤ ∑ i ∈ S, ‖T i‖^2 := by
    exact Finset.sum_le_sum fun i hi => pow_le_pow_left₀ ha.le (ht i hi) 2
  simpa using hh.trans hb

end B33
#print axioms B33.ge_exponents
#print axioms B33.ge_common
#print axioms B33.ge_corner
#print axioms B33.ge_scale
#print axioms B33.ge_grid
#print axioms B33.ge_moment
#print axioms B33.ge_cut
#print axioms B33.ge_count
