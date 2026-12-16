import Mathlib

namespace B33

noncomputable def Moving (v : ℝ) : Set ℝ := Set.Icc (32-v+0.1) (32-v/2-0.1)

theorem moving_cover {a b v : ℝ} (ha : 1 ≤ a) (hab : b ≤ a+0.1)
    (h1 : a ≤ v) (h2 : v ≤ b) : Moving v ⊆ Moving a ∪ Moving b := by
  intro x hx
  rcases Set.mem_Icc.mp hx with ⟨l,r⟩
  by_cases h : 32-a+0.1 ≤ x
  · exact Or.inl (Set.mem_Icc.mpr ⟨h, by linarith⟩)
  · exact Or.inr (Set.mem_Icc.mpr ⟨by linarith, by linarith⟩)

theorem moving_old {v : ℝ} (hl : 10.99 ≤ v) (hr : v ≤ 11) :
    Set.Icc (22:ℝ) 26 ⊆ Moving v := by
  intro x hx
  rcases Set.mem_Icc.mp hx with ⟨l,r⟩
  exact Set.mem_Icc.mpr ⟨by linarith, by linarith⟩

theorem moving_step {v x p : ℝ} (hv : 1 ≤ v)
    (hx : x < 32-v+0.1) (hp : p ≤ 0.25) : x+p < 32-v/2-0.1 := by
  linarith

theorem moving_budget {y r q v u a l : ℝ}
    (hy : y ≤ 112.02) (hr : 95.99 ≤ r) (hq : 84.99 ≤ q)
    (ha : v-0.005 ≤ a) (ha' : a ≤ v)
    (hl : u-0.005 ≤ l) (hl' : l ≤ u) (hu : u ∈ Moving v) :
    2*y-2*r-a-l ≤ -0.03 ∧ 2*y-2*r-q/2 ≤ -10 ∧
    2*y-2*r+(r-a)/2+a-(y-l) ≤ -0.06 := by
  rcases Set.mem_Icc.mp hu with ⟨lo,hi⟩
  constructor
  · linarith
  constructor <;> linarith

theorem moving_shared {q c a b g : ℝ} (hq : 0 < q) (hc : 0 < c)
    (ha : 0 < a) (hb : 0 < b) (hg : 0 < g) :
    (q*c*g)/(q*c*a*b/g) = g^2/(a*b) ∧
    (c*g)/(q*c*a*b/g) = g^2/(q*a*b) := by
  constructor <;> field_simp

theorem moving_cost {q c A : ℝ} (hq : 0 < q) (hc : 0 < c) (ha : 0 < A) :
    q*c*A^2/(q*c*A)^2 = 1/(q*c) := by
  field_simp

#print axioms moving_cover
#print axioms moving_old
#print axioms moving_step
#print axioms moving_budget
#print axioms moving_shared
#print axioms moving_cost
end B33
