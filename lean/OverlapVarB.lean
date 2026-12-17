import Mathlib

namespace B33

theorem bovvar_double {ι κ : Type*} (s : Finset ι) (t : Finset κ) (a : ι → κ → ℝ) :
    (∑ i ∈ s, (∑ j ∈ t, a i j)^2) =
    ∑ j ∈ t, ∑ k ∈ t, ∑ i ∈ s, a i j*a i k := by
  simp only [sq, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]
  simp only [mul_comm]

theorem bovvar_bound (s n c w : ℝ) (hs : 0 ≤ s) (hn : 0 ≤ n) (hc : 0 ≤ c)
    (hw : 0 ≤ w) (h : s^2 ≤ n^2*(c*s+w^2)) : s ≤ 2*c*n^2+2*n*w := by
  by_cases e : s ≤ 2*c*n^2
  · nlinarith
  have g := mul_le_mul_of_nonneg_right (le_of_not_ge e) hs
  by_contra! f
  have l : 2*n*w < s := by nlinarith [mul_nonneg hc (sq_nonneg n)]
  have m := mul_self_lt_mul_self (by positivity : 0 ≤ 2*n*w) l
  nlinarith

theorem bovvar_scale (n t w h : ℝ) :
    h*(n*t)^4*(n^2+n*w) = (n*t)^6*(h/t^2)+h*n^5*t^4*w := by
  by_cases ht : t = 0
  · simp [ht]
  · field_simp

theorem bovvar_subst (d r k j : ℝ) :
    d-2*r = d+2*(d+k-2*r)-2*(d+k-r) ∧
    d-(j-r)/2 = d+(j-3*r)+(j-r)/2-2*(j-2*r) ∧
    (j-r)/2-k = d+(d+k-2*r)+(j-r)/2-2*(d+k-r) :=
  by repeat' first | apply And.intro | ring

end B33

#print axioms B33.bovvar_double
#print axioms B33.bovvar_bound
#print axioms B33.bovvar_scale
#print axioms B33.bovvar_subst
