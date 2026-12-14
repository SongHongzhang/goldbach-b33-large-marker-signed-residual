import Mathlib

namespace B33
open Finset

/-- Equal sums and equal sums of inverses force a product to vanish.
    The ring need not be a domain. -/
theorem inverse_energy_factor {R : Type*} [CommRing R]
    (x y u w a b c d : R) (hx : x*a = 1) (hy : y*b = 1)
    (hu : u*c = 1) (hw : w*d = 1) (hs : x+y = u+w) (hi : a+b = c+d) :
    (x+y)*(u-x)*(u-y) = 0 := by
  have hxy : x*y*(a+b) = x+y := by
    linear_combination y * hx + x * hy
  have huw : u*w*(a+b) = x+y := by
    rw [hi, hs]
    linear_combination w * hu + u * hw
  linear_combination u*w * hxy - x*y * huw - u*(x+y) * hs

/-- The common obstruction in the two congruences for y divides two. -/
theorem energy_common_divisor {x y c r : ℕ} (hr : r ∣ c) (hc : x.Coprime c)
    (hs : r ∣ x+y) (hd : x ≡ y [MOD r]) : r ∣ 2 := by
  have h : r ∣ 2*x := by
    rw [two_mul, ← Nat.modEq_zero_iff_dvd]
    exact (hd.add_left x).trans (Nat.modEq_zero_iff_dvd.mpr hs)
  exact (hc.of_dvd_right hr).symm.dvd_mul_right.mp h

/-- The collision count also bounds the 4/3 power sum of multiplicities. -/
theorem multiplicity_holder {ι : Type*} (t : Finset ι) (m b : ι → ℝ) :
    (∑ i ∈ t, m i * b i)^4 ≤
    (∑ i ∈ t, |m i|)^2 * (∑ i ∈ t, m i^2) * ∑ i ∈ t, b i^4 := by
  have hs := sum_mul_sq_le_sq_mul_sq t (fun i => Real.sqrt |m i|)
    (fun i => Real.sqrt |m i| * |b i|)
  simp only [← mul_assoc, ← sq, Real.sq_sqrt (abs_nonneg _), mul_pow, sq_abs] at hs
  have h0 : (∑ i ∈ t, m i * b i)^2 ≤
      (∑ i ∈ t, |m i|) *
      ∑ i ∈ t, |m i| * b i^2 := by
    refine le_trans ?_ hs
    rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (by
      simpa only [abs_mul] using abs_sum_le_sum_abs (fun i => m i * b i) t) 2
  have h1 := sum_mul_sq_le_sq_mul_sq t (fun i => |m i|) (fun i => b i^2)
  simp only [sq_abs, ← pow_mul] at h1
  rw [show 4 = 2*2 by decide, pow_mul]
  refine (pow_le_pow_left₀ (sq_nonneg _) h0 2).trans ?_
  rw [mul_pow, mul_assoc]
  exact mul_le_mul_of_nonneg_left h1 (sq_nonneg _)

/-- Squared error exponents, prior to derivative and cutoff losses. -/
theorem medium_savings {p d v g : ℝ} (hp : p ≤ 59/128)
    (hd : d ≤ 1/16 - g) (hv : v ≤ 67/128 - g) (hg : 0 ≤ g) :
    let h := p+d+v-1+g
    h-d ≤ -1/64 ∧
    2*h+3/4*v-p-(d+h)/4 ≤ -1/512 ∧
    2*h-v ≤ -55/128 := by
  dsimp
  constructor
  · linarith
  constructor <;> linarith

end B33

#print axioms B33.inverse_energy_factor
#print axioms B33.energy_common_divisor
#print axioms B33.multiplicity_holder
#print axioms B33.medium_savings
