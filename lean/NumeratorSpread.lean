import Mathlib

namespace B33

theorem bnspz_phase (a d g t : ℚ) (hd : d ≠ 0) (hg : g ≠ 0) :
    a*(g*t)/(g*d)=a*t/d := by field_simp

theorem bnspz_mean (s : Finset ℕ) (f : ℕ → ℂ) (m : ℂ)
    (h : ∑ i ∈ s, f i = (s.card : ℂ)*m) :
    ∑ i ∈ s, (f i - m) = 0 := by
  rw [Finset.sum_sub_distrib,h,Finset.sum_const,nsmul_eq_mul,sub_self]

theorem bnspz_dual (p r : ℚ) (hp : 0 < p) (hr : 0 < r) :
    p^2/r^3*r*(1+(r^3/p)/r)*(r^3/p) = r*(p+r^2) := by
  field_simp

theorem bnspz_variance (f r t p : ℝ) (hf : 0 ≤ f) (hr : 0 < r)
    (hp : 0 ≤ p) (hu : f ≤ r) (ht : p ≤ t) (hs : f^2 ≤ t) :
    f^2/r^2*(p+f^2) ≤ 2*t := by
  calc
    _ ≤ 1*(p+f^2) := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [div_le_iff₀ (by positivity), one_mul]
      exact pow_le_pow_left₀ hf hu 2
    _ ≤ _ := by linarith

theorem bnspz_trace (d : ℚ) (hd : d ≤ 50.5) :
    2*d-112 ≤ -11 ∧ d-85/2-11 ≤ -3 ∧ 3*d-112 ≤ 39.5 := by
  constructor
  · linarith
  constructor <;> linarith

end B33

#print axioms B33.bnspz_phase
#print axioms B33.bnspz_mean
#print axioms B33.bnspz_dual
#print axioms B33.bnspz_variance
#print axioms B33.bnspz_trace
