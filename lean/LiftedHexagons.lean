import Mathlib

namespace B33

theorem lh_scale {F : Type*} [Field F] (t m s a k : F)
    (ht : t ≠ 0) (hm : m ≠ 0) (hs : t^2=m*s) :
    -a*s*k^3/t^2 = -a*k^3/m := by
  field_simp
  rw [hs]
  ring

theorem lh_crt {R : Type*} [CommRing R] (q t z a b : R)
    (h : a*q+b*t = 1) :
    z*a*q + z*b*t = z := by linear_combination z*h

theorem lh_grid {R : Type*} [CommRing R] (a s k l r t q c : R)
    (hk : t*k = 0) (hq : t*q = 0) :
    -a*s*(l+t*k)^3 + r*(c+t*q) = -a*s*l^3+r*c := by
  rw [hk,hq,add_zero,add_zero]

theorem lh_pair {F : Type*} [Field F] (x h : F)
    (hx : x ≠ 0) (hu : 1+h*x ≠ 0) :
    1/x + 1/(-x/(1+h*x)) = -h ∧ x + (-x/(1+h*x)) = h*x^2/(1+h*x) := by
  constructor
  · field_simp
    ring
  · apply (eq_div_iff hu).mpr
    rw [add_mul, div_mul_cancel₀ _ hu]
    ring

theorem lh_unit {F : Type*} [Field F] (x h : F)
    (hh : h ≠ 0) (hu : 1+h*x ≠ 0) :
    h*x^2/(1+h*x) = ((1+h*x)+1/(1+h*x)-2)/h := by
  field_simp
  ring

theorem lh_shift {R : Type*} [CommRing R] (x h z : R) :
    (x+z)^2*(1+h*x)-x^2*(1+h*(x+z)) =
      z*x*(2+h*x)+z^2*(1+h*x) := by ring

theorem lh_moment {ι : Type*} (s : Finset ι) (x : ι → ℝ) (a : ℝ)
    (ha : 0 ≤ a) (h : s.card*a ≤ ∑ i ∈ s, x i^2) :
    s.card*a^3 ≤ ∑ i ∈ s, x i^6 := by
  have h1 : ∑ i ∈ s, (3*a^2*x i^2-2*a^3) ≤ ∑ i ∈ s, x i^6 := by
    apply Finset.sum_le_sum
    intro i _
    nlinarith [mul_nonneg (sq_nonneg (x i^2-a)) (show 0 ≤ x i^2+2*a by positivity)]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul] at h1
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg a)]

#print axioms lh_scale
#print axioms lh_crt
#print axioms lh_grid
#print axioms lh_pair
#print axioms lh_unit
#print axioms lh_shift
#print axioms lh_moment
end B33
