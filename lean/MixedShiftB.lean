import Mathlib

namespace B33

theorem bmshz_line {F : Type} [Field F] (a b x y z w : F)
    (hn : a ≠ 0 ∨ b ≠ 0)
    (hu : a*x+b*y=0) (hv : a*z+b*w=0) :
    x*w=y*z := by
  rcases hn with h|h
  · have : a*(x*w-y*z)=0 := by linear_combination w*hu - y*hv
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h)
  · have : b*(x*w-y*z)=0 := by linear_combination x*hv - z*hu
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h)

theorem bmshz_max {ι : Type} (s : Finset ι) (f : ι → ℝ) (x : ι) (h : x ∈ s) :
    (f x)^2 ≤ ∑ i ∈ s, (f i)^2 :=
  Finset.single_le_sum (f := fun i => (f i)^2) (fun i _ => sq_nonneg (f i)) h

theorem bmshz_split (m u e r : ℝ) (h : m ≤ u + e)
    (he : 0 ≤ e) (hr : 0 ≤ r) (ht : r ≤ 1) (hm : 0 ≤ m) :
    (r*m)^2 ≤ 2*u^2*r^2 + 2*e^2 := by
  have hb : r*m ≤ r*u+e := by
    nlinarith [mul_le_mul_of_nonneg_left h hr, mul_le_mul_of_nonneg_right ht he]
  have h1 := pow_le_pow_left₀ (mul_nonneg hr hm) hb 2
  nlinarith [sq_nonneg (r*u-e)]

theorem bmshz_mass (c a : ℝ) (hc : 74.96 ≤ c) (ha : a ≤ 17.02) :
    44-c ≤ -22 ∧ (44-c-a)/2 ≤ -a ∧ (c+2*c-22)/2-2*c = -c/2-11 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bmshz_norm (M P T : ℝ) (hm : 0 < M) (hp : 0 < P) :
    M^2*(M^2*T)/(M^2*P)^2 = T/P^2 := by field_simp

theorem bmshz_save (s δ : ℝ) (hs : 55.99 ≤ s) :
    107 + 4*(5+δ) - (4*s-149)/2 - 11 ≤ 78.52+4*δ ∧
    78.52+4*δ-176 = -97.48+4*δ := by
  constructor <;> linarith

end B33

#print axioms B33.bmshz_line
#print axioms B33.bmshz_max
#print axioms B33.bmshz_split
#print axioms B33.bmshz_mass
#print axioms B33.bmshz_norm
#print axioms B33.bmshz_save
