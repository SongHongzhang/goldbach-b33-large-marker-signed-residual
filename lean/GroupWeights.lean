import Mathlib

namespace B33

theorem group_pairs {a b : ℝ} (ha : 0.0468 < a) (ha' : a < 0.0781)
    (hb : 0.0468 < b) (hb' : b < 0.0781)
    (h1 : a+b < 0.0781 ∨ 0.12495 < a+b)
    (h2 : a+b < 0.14035 ∨ 0.18745 < a+b) :
    0.12495 < a+b ∧ a+b < 0.14035 := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> constructor <;> linarith

theorem group_triples {a b : ℝ} (ha : 0.0468 < a) (ha' : a < 0.0781)
    (hb : 0.12495 < b) (hb' : b < 0.14035)
    (h1 : a+b < 0.14035 ∨ 0.18745 < a+b)
    (h2 : a+b < 0.20285 ∨ 0.24995 < a+b) :
    0.18745 < a+b ∧ a+b < 0.20285 := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> constructor <;> linarith

theorem group_cut {a b : ℝ}
    (h : (0.0468 < a ∧ 0.18745 < b) ∨ (0.12495 < a ∧ 0.12495 < b))
    (hc : a+b < 0.20285 ∨ 0.24995 < a+b) : 0.24995 < a+b := by
  rcases h with h|h <;> rcases hc with hc|hc <;> linarith

theorem group_high {m n i j : ℝ} (hs : m+n ≤ 1.0778)
    (hi : 0.0471 < i) (hj : j ≤ 0.0625)
    (hm : 0.5622 < m) : 0.0312 < m+i-(n+j) := by
  linarith

theorem group_count {x y z : ℕ} (hz : z ≤ 1)
    (hl : 12495*x+18745*y+24995*z < 56220 ∨
      13140*x+19390*y+25640*z ≤ 57080) : 2*x+3*y+4*z ≤ 8 := by
  have h : y ≤ 3 := by omega
  interval_cases z <;> interval_cases y <;> omega

theorem group_tail {y z : ℕ} (hz : z ≤ 1)
    (hl : 4680+18745*y+24995*z < 56220 ∨
      4680+19390*y+25640*z ≤ 57080) : 1+3*y+4*z ≤ 8 := by
  interval_cases z <;> omega

theorem group_no_large {x y g : ℕ} (hg : g ≤ 1) (hc : g = 0 ∨ x = 0)
    (hu : 50700 < 14035*x+20285*y+7810*g+1540)
    (hl : 2*x+3*y+g ≤ 8) : 2*x+3*y+g = 8 := by
  omega

theorem group_weight {r k : ℝ} (hl : 2 ≤ k) (hu : k ≤ r-2) :
    0 < r/(2*k*(r-k)) ∧ r/(2*k*(r-k)) ≤ 1/2 := by
  have hk : 0 < k := by linarith
  have hr : 0 < r := by linarith
  have hg : 0 < r-k := by linarith
  have ht : 0 < 2*k*(r-k) := by positivity
  refine ⟨by positivity,(div_le_iff₀ ht).2 ?_⟩
  nlinarith [mul_nonneg (sub_nonneg.mpr hl) (show 0 ≤ r-k-2 by linarith)]

theorem group_residual {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ha' : a ≤ 1) (hb' : b ≤ 1) (hh : a ≤ 1/2 ∨ b ≤ 1/2) :
    1/2 ≤ 1-a*b ∧ 1-a*b ≤ 1 := by
  rcases hh with hh|hh
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_left hb' ha]
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_right ha' hb]

theorem group_double {m n p q : ℝ} (hs : m+n ≤ 1.0778)
    (hp : 2*0.24995 < p) (hq : 2*0.24995 < q) :
    m+n-p-q < 0.0781 := by
  linarith

end B33

#print axioms B33.group_pairs
#print axioms B33.group_triples
#print axioms B33.group_cut
#print axioms B33.group_high
#print axioms B33.group_count
#print axioms B33.group_tail
#print axioms B33.group_no_large
#print axioms B33.group_weight
#print axioms B33.group_residual
#print axioms B33.group_double
