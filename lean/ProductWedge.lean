import Mathlib

namespace B33

/-- Select a cutoff that works for both parts of the decomposition. -/
theorem row_cutoff {a q ε : ℝ} (hq : 7/16 ≤ q) (hq' : q ≤ 19/40)
    (he : 0 < ε) (he' : ε ≤ 1/1000) (ha : 5*a/2+q ≤ 31/16-2*ε) :
    let b := max (1/100) (a+q-1+ε)
    a ≤ 3/5 ∧ 0 < b ∧ 4*b < 7/16 ∧
    3*a/2+b+1/16 ≤ 1-ε ∧ q-b ≤ 1-a-ε := by
  dsimp
  rcases le_total (1/100 : ℝ) (a+q-1+ε) with h|h
  · rw [max_eq_right h]
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h]
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem row_terms {a q u v j ε : ℝ} (ha : a ≤ 3/5)
    (hq : q ≤ 19/40) (he : ε ≤ 1/1000)
    (hl : a+11*q/4 ≤ 59/32-2*ε) (hu : v ≤ u) (hp : u+v = q)
    (hv : q-v ≤ 1-a-ε) (hj : j ≤ 1/16) :
    let w := if u+j ≤ 1-a-ε then u+j else u
    let h := a+q+j-1
    q/2+j ≤ w ∧ a+w-1 ≤ -ε ∧
    2*h-w ≤ -1/40 ∧ 2*h+q+j-w/2-a ≤ -2*ε := by
  dsimp only
  split <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

/-- The gap above the product line holds uniformly in the smaller prime. -/
theorem product_wedge {a q δ ε : ℝ} (hq : 7/16 ≤ q)
    (hd : q ≤ 19/40-δ) (he : 0 < ε)
    (hp : a+q ≤ 1 + min (3/128) (15*δ/4) - ε) :
    let d := max 0 (2*q-15/16)
    5*(a+d)/2+q ≤ 31/16-ε ∧ a+d+11*q/4 ≤ 59/32-ε := by
  dsimp
  have h₁ := min_le_left (3/128 : ℝ) (15*δ/4)
  have h₂ := min_le_right (3/128 : ℝ) (15*δ/4)
  rcases le_total (0 : ℝ) (2*q-15/16) with h|h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

theorem wedge_endpoint (q : ℝ) (hq : 15/32 ≤ q) :
    59/32 - 11*q/4 - max 0 (2*q-15/16) + q =
      1 + 15/4 * (19/40-q) := by
  rw [max_eq_right (by linarith : 0 ≤ 2*q-15/16)]
  ring

theorem high_marker_window {q t : ℝ} (hq : q ≤ 0.501)
    (ht : 0.065 ≤ t) (ht' : t ≤ 0.067) :
    2*q + 1/16 < 1+t ∧ 4*q+6*t < 77/32 ∧ 2*q+6*t < 47/32 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

/-- The totals of the two families need not be comparable. Normalize
    their errors separately before matching the smaller family. -/
theorem common_mass {ι : Type*} (s : Finset ι) (P N M E F : ι → ℝ)
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (p : ∀ i ∈ s, a * (M i - E i) ≤ P i)
    (n : ∀ i ∈ s, b * (M i - F i) ≤ N i)
    (hp : ∀ i ∈ s, 0 ≤ P i) (hn : ∀ i ∈ s, 0 ≤ N i)
    (he : ∀ i ∈ s, 0 ≤ E i) (hf : ∀ i ∈ s, 0 ≤ F i) :
    min a b * ((∑ i ∈ s, M i) - (∑ i ∈ s, E i) - (∑ i ∈ s, F i)) ≤
      ∑ i ∈ s, min (P i) (N i) := by
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  rcases le_total (M i - E i - F i) 0 with h|h
  · exact (mul_nonpos_of_nonneg_of_nonpos (le_min ha.le hb.le) h).trans
      (le_min (hp i hi) (hn i hi))
  · apply le_min
    · exact (mul_le_mul (min_le_left a b) (sub_le_self _ (hf i hi)) h ha.le).trans (p i hi)
    · exact (mul_le_mul (min_le_right a b)
        (show M i - E i - F i ≤ M i - F i by linarith [he i hi]) h hb.le).trans (n i hi)

end B33

#print axioms B33.row_cutoff
#print axioms B33.row_terms
#print axioms B33.product_wedge
#print axioms B33.wedge_endpoint
#print axioms B33.high_marker_window
#print axioms B33.common_mass
