import Mathlib

namespace B33

theorem qe_layers {a b c u v w t : ℝ} (ha : a ≤ c) (hb : b ≤ c)
    (hw : w+c/2 ≤ 0)
    (hu' : 4*u+a ≤ 2*t) (hv' : 4*v+b ≤ 2*t) :
    (a+b)/2+u+v+w ≤ t := by
  linarith

theorem qe_orthog {k s : ℝ} (h : s+14/13 ≤ max (1-k) (10/13)+10/13) :
    s ≤ 9/13-min k (3/13) := by
  rcases le_total k (3/13) with hl|hl
  · rw [min_eq_left hl]
    rw [max_eq_left (by linarith)] at h
    linarith
  · rw [min_eq_right hl]
    rw [max_eq_right (by linarith)] at h
    linarith

theorem qe_energy {s v e : ℝ} (hp : 0 ≤ v) (hv : v ≤ 1/39) (hs : s ≤ 9/13-v)
    (h : e ≤ 4+5*s-8*(10/13) ∨ e ≤ max (s+12/13)
      (max (21*s/8+1/4-4/13) (3*s-4/13))) :
    e ≤ s+14/13-2*v := by
  rcases h with h|h
  · linarith
  rcases le_max_iff.mp h with h|h
  · linarith
  rcases le_max_iff.mp h with h|h <;> linarith

theorem qe_scale {s k e : ℝ} :
    -k/2+3*(s-9/13)/2+(e-(1-k)-2*s)/2 =
    (s+e-1-3*(9/13))/2 := by ring

theorem qe_lifts {s k h e : ℝ} (he : e ≤ s+14/13-2*k)
    (hs : s ≤ 9/13) :
    h+(k+e)/2-9/13-(1-k)/2 ≤ h-4/13 := by linarith

theorem qe_sum {ι : Type*} (S : Finset ι) (r e : ι → ℝ) (C : ℝ)
    (hz : ∀ i ∈ S, 0 ≤ e i) (hr : ∀ i ∈ S, 0 ≤ r i) (he : ∀ i ∈ S, e i ≤ C * r i) :
    (∑ i ∈ S, Real.sqrt (r i) * Real.sqrt (e i))^2 ≤
      C * (∑ i ∈ S, r i)^2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq S (fun i => Real.sqrt (r i))
    (fun i => Real.sqrt (e i))
  simp_rw [Finset.sum_congr rfl (fun i hi => Real.sq_sqrt (hr i hi)),
      Finset.sum_congr rfl (fun i hi => Real.sq_sqrt (hz i hi))] at h
  refine h.trans ?_
  rw [sq, mul_left_comm]
  apply mul_le_mul_of_nonneg_left _ (Finset.sum_nonneg hr)
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum he

end B33
#print axioms B33.qe_layers
#print axioms B33.qe_orthog
#print axioms B33.qe_energy
#print axioms B33.qe_scale
#print axioms B33.qe_lifts
#print axioms B33.qe_sum
