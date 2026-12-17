import Mathlib

namespace B33

theorem bslotarc_cauchy {ι : Type} [Fintype ι] (f : ι → ℝ) :
    (∑ i, f i)^2 ≤ (Fintype.card ι : ℝ) * ∑ i, (f i)^2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset ι) (fun _ => (1:ℝ)) f

theorem bslotarc_complex {ι : Type} [Fintype ι] (f : ι → ℂ) :
    Complex.normSq (∑ i, f i) ≤ (Fintype.card ι : ℝ) * ∑ i, Complex.normSq (f i) := by
  simp only [Complex.normSq_apply, Complex.re_sum, Complex.im_sum, ← sq, Finset.sum_add_distrib, mul_add]
  exact add_le_add (bslotarc_cauchy _) (bslotarc_cauchy _)

theorem bslotarc_phase (r t s x y : ℝ) :
    r*(x-y+t-s)-(t-s)=r*x-r*y+(r-1)*t-(r-1)*s := by ring

theorem bslotarc_equal (i j d a t : ℤ) (hd : d = 2*t+1)
    (hi : 0 ≤ i) (hj : 0 ≤ j) (hi' : i < d) (hj' : j < d)
    (h : 2*(i-j)=d*a) : i=j := by
  have hh : a=2*(i-j-t*a) := by linear_combination -h - a*hd
  by_cases hk : i-j-t*a = 0
  · rw [hk] at hh
    rw [hh] at h
    omega
  rcases lt_or_gt_of_ne hk with hl | hl
  · nlinarith
  · nlinarith

theorem bslotarc_width (x y l u w : ℝ) (a : l ≤ x) (b : x < u)
    (c : l ≤ y) (d : y < u) (h : u-l ≤ w) : |x-y| < w := by
  rw [abs_lt]
  constructor <;> linarith

end B33

#print axioms B33.bslotarc_cauchy
#print axioms B33.bslotarc_complex
#print axioms B33.bslotarc_phase
#print axioms B33.bslotarc_equal
#print axioms B33.bslotarc_width
