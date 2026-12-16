import Mathlib

namespace B33

theorem bdtmz_tail {ι : Type} (s : Finset ι) (f : ι → ℝ) (T : ℝ) (hT : 0 ≤ T) :
    T * ∑ i ∈ s.filter (fun i => T < f i), f i ≤ ∑ i ∈ s, (f i)^2 := by
  rw [Finset.mul_sum]
  refine le_trans (b := ∑ i ∈ s.filter (fun i => T < f i), (f i)^2) ?_ ?_
  · refine Finset.sum_le_sum fun i hi => ?_
    have h := (Finset.mem_filter.mp hi).2
    by_cases hp : 0 ≤ f i
    · simpa [sq] using mul_le_mul_of_nonneg_right h.le hp
    · exact False.elim (by linarith)
  · exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun i _ _ =>
      sq_nonneg (f i)

theorem bdtmz_margin {ι : Type} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (f i)^2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) f

theorem bdtmz_fee (k t : ℝ) (h : 2*k + t < 11) :
    (-11+t)/2 < -k ∧ -22-(-11-t) = -11+t ∧ -11-(-t) = -11+t := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bdtmz_split (a b c d e U V : ℝ) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (h : a+b+c ≤ U) (g : b+c ≤ V)
    (hd : 0 ≤ d) (he : 0 ≤ e) :
    a*d + b*e + c ≤ U*d+V*e+c := by
  nlinarith [mul_le_mul_of_nonneg_right (show a ≤ U by linarith) hd,
    mul_le_mul_of_nonneg_right (show b ≤ V by linarith) he]

theorem bdtmz_example (s : ℝ) (h : 55.99 ≤ s) :
    (2*5.1+0.75:ℝ) < 11 ∧ (11-0.75:ℝ)/2 = 5.125 ∧
    107+4*5.1-(4*s-149)/2-11-0.75 ≤ 78.17 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdtmz_tail
#print axioms B33.bdtmz_margin
#print axioms B33.bdtmz_fee
#print axioms B33.bdtmz_split
#print axioms B33.bdtmz_example
