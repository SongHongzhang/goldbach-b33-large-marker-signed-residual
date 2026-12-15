import Mathlib

namespace B33

theorem wc_width {m q d i C : ℝ} (hm : m < 0.5785) (hs : m+q ≤ 1.0855)
    (hd : 0.0394 < d) (hi : i ≤ 0.0625)
    (hc : C = min 0.2631 (0.24995 + |m+d-q-i|/4)) :
    m-2*C < 0.0544 ∧ m < 0.562275+3*(C-0.24995) := by
  rw [hc, min_def]
  split <;> constructor <;> linarith [le_abs_self (m+d-q-i), abs_nonneg (m+d-q-i)]

theorem wc_cut {s e T : ℝ} (hs : s < 0.21055 ∨ T < s)
    (he : 0 ≤ e) (hu : e < 0.0231) (ht : 0.24995 ≤ T) :
    0.24995 < s+e ↔ T < s := by
  rcases hs with hs|hs <;> constructor <;> intro h <;> linarith

theorem wc_adjacent {x y m C : ℝ} (hm : m-2*C < 0.0544)
    (hx : C < x) (hy : C < m-y) : y-x < 2*0.0392 := by linarith

theorem wc_rank {w k t m : ℝ} (ht : 0 ≤ t)
    (hm : m < 0.562275+3*t) (hl : 0.062475*w+k*t ≤ m)
    (h : 3 ≤ k ∨ w ≤ 8) : w < 9 := by
  rcases h with h|h
  · linarith [mul_le_mul_of_nonneg_right h ht]
  · linarith

theorem wc_tail {y z : ℕ} (hz : z ≤ 1)
    (h : 3920 + 18745*y + 24995*z < 57850) : 1+3*y+4*z ≤ 8 := by
  interval_cases z <;> omega

theorem wc_pair {x y a : ℝ} (hx : 0.0392 < x) (hy : 0.0392 < y)
    (hs : x+y < 0.0856) (ha : 0.12495 < a) (hu : a < 0.14805)
    (hc : a+x < 0.14805 ∨ 0.18745 < a+x)
    (hd : a+x+y < 0.21055 ∨ 0.24995 < a+x+y) : False := by
  rcases hc with hc|hc <;> rcases hd with hd|hd <;> linarith

theorem wc_third {x y z : ℝ} (hs : x+y < 0.0856)
    (hy : 0.0392 < y) (hz : z < 0.0856)
    (hc : x+z < 0.0856 ∨ 0.12495 < x+z)
    (hd : x+y+z < 0.14805 ∨ 0.18745 < x+y+z) : x+z < 0.0856 := by
  rcases hc with hc|hc <;> rcases hd with hd|hd <;> linarith

theorem wc_four {a b : ℝ} (ha : a < 0.0856) (hb : b < 0.0856)
    (hl : 4*0.0392 < a+b) (hc : a+b < 0.14805 ∨ 0.18745 < a+b) :
    False := by rcases hc with hc|hc <;> linarith

theorem wc_counts :
    (2:ℝ)*(5/12)*(6/10) = 1/2 ∧
    (2:ℝ)*(2/3)/4 + (1/2)*(4/6) = 2/3 ∧
    (2:ℝ)*0.21055+0.0856 < 0.507 ∧
    (3:ℝ)*0.18745+2*0.0392 > 0.5785 ∧
    (1.0855:ℝ)-4*0.24995 < 0.12495 := by norm_num

theorem wc_residual {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hu : x ≤ 1) (hv : y ≤ 1) (h : x ≤ 2/3 ∨ y ≤ 2/3) :
    1/3 ≤ 1-x*y ∧ 1-x*y ≤ 1 := by
  rcases h with h|h
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_left hv hx]
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_right hu hy]

end B33

#print axioms B33.wc_width
#print axioms B33.wc_cut
#print axioms B33.wc_adjacent
#print axioms B33.wc_rank
#print axioms B33.wc_tail
#print axioms B33.wc_pair
#print axioms B33.wc_third
#print axioms B33.wc_four
#print axioms B33.wc_counts
#print axioms B33.wc_residual
