import Mathlib

namespace B33

theorem bisoedge_walsh (m : ℕ) (t : ℝ) :
    (↑(m+1) : ℝ)*(t^m-t*t^(m+1)) = (1-t^2)*((m+1)*t^m) := by
  push_cast
  rw [pow_succ]
  ring

theorem bisoedge_noise (J : ℝ) (hJ : 2 ≤ J) (d : ℕ) (hd : 4*(d : ℝ) ≤ J) :
    ∃ p ∈ Set.Icc (1/J) (2/J), p*(1-p)^d = 1/J := by
  have j : 0 < J := by linarith
  have h1 : 1/J ≤ 2/J := by gcongr; norm_num
  have h2 : 2/J ≤ 1 := (div_le_one j).mpr hJ
  have h3 := one_add_mul_le_pow (show -2 ≤ -(2/J) by linarith) d
  have h4 : (1-2/J)^d ≥ (1:ℝ)/2 := by
    rw [sub_eq_add_neg]
    apply le_trans _ h3
    field_simp
    linarith
  have h5 : (1-1/J)^d ≤ 1 := pow_le_one₀ (by linarith) (by have := one_div_pos.mpr j; linarith)
  have ht : 1/J ∈ Set.Icc ((1/J)*(1-1/J)^d) ((2/J)*(1-2/J)^d) := by
    constructor
    · exact mul_le_of_le_one_right (by positivity) h5
    · calc
        1/J = (2/J)*(1/2) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left h4 (by positivity)
  exact intermediate_value_Icc (f := fun p : ℝ => p*(1-p)^d) h1 (by fun_prop) ht

theorem bisoedge_bound (x y z : ℝ) (h : x ≤ y+z) (h' : z ≤ x/4) :
    3*x ≤ 4*y := by linarith

theorem bisoedge_count (s x y z : ℝ) (hx : x ≤ 85.00001)
    (hy : y ≤ 11) (hz : 111.9999 ≤ z) (hs : s ≤ 56.01) :
    let k := s+x+y-z
    k+2*6.01+1.6 < 53.7 ∧ k+6.01+7.6 < 53.7 ∧ 2*k+6.01-53.7 < 32.34 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem bisoedge_conflict (a b c d : ℝ) (h : a ≤ b*c) (g : 0 ≤ d) :
    d*a ≤ b*(c*d) := by nlinarith [mul_le_mul_of_nonneg_left h g]

end B33

#print axioms B33.bisoedge_walsh
#print axioms B33.bisoedge_noise
#print axioms B33.bisoedge_bound
#print axioms B33.bisoedge_count
#print axioms B33.bisoedge_conflict
