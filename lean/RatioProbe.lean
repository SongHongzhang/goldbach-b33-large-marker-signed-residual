import Mathlib

namespace B33

open Filter Topology

theorem rp_support (D U V L R : ℝ) (hD : 0 < D) (hL : 0 < L)
    (h : L^4 * D * R ≤ U*V) (hr : 1 ≤ R) :
    D ≤ U*V/L^4 := by
  rw [le_div_iff₀ (by positivity), mul_comm]
  exact le_trans (le_mul_of_one_le_right (by positivity) hr) h

theorem rp_exact (u p v w : ℕ) (hc : u.Coprime p) (hu : 0 < u)
    (h : p*v=u*w) : ∃ b, v=b*u ∧ w=b*p := by
  obtain ⟨b,hb⟩ := hc.dvd_of_dvd_mul_left (show u ∣ p*v from ⟨w,h⟩)
  refine ⟨b, hb.trans (Nat.mul_comm u b), Nat.eq_of_mul_eq_mul_left hu ?_⟩
  rw [← h, hb]
  ring

theorem rp_diag (u p : ℝ) (hu : 0 < u) (hp : 0 < p) (h : p ≠ u) :
    Real.log (p/u) ≠ 0 := by
  intro he
  apply h
  have e := Real.exp_log (div_pos hp hu)
  rw [he, Real.exp_zero, eq_div_iff hu.ne', one_mul] at e
  exact e.symm

theorem rp_moments (x : ℝ) :
    (x-1)*(x-2)/2 - x*(x-2) + x*(x-1)/2 = 1 ∧
    -x*(x-2)+2*(x*(x-1)/2) = x ∧
    -x*(x-2)+4*(x*(x-1)/2) = x^2 := by
  refine ⟨?_,?_,?_⟩ <;> ring

theorem rp_limit {ι : Type*} (s : Finset ι) (z : ι → ℝ)
    (f : ι → ℝ → ℂ) (c : ι → ℂ)
    (hit : ∀ i ∈ s, z i = 0 → Tendsto (f i) atTop (𝓝 (c i)))
    (miss : ∀ i ∈ s, z i ≠ 0 → Tendsto (f i) atTop (𝓝 0)) :
    Tendsto (fun T => ∑ i ∈ s, f i T) atTop (𝓝 (∑ i ∈ s with z i = 0, c i)) := by
  rw [Finset.sum_filter]
  apply tendsto_finsetSum
  intro i hi
  split
  · exact hit i hi ‹_›
  · exact miss i hi ‹_›

#print axioms rp_support
#print axioms rp_exact
#print axioms rp_diag
#print axioms rp_moments
#print axioms rp_limit
end B33
