import Mathlib

namespace B33
open Finset

theorem shift_vanish {q j d : ℕ} (hq : q.Prime) (hd : ¬ q ∣ d) :
    d ∣ q*j ↔ d ∣ j := by
  have h := (hq.coprime_iff_not_dvd.mpr hd).symm
  exact ⟨h.dvd_of_dvd_mul_left, fun hj => dvd_mul_of_dvd_right hj _⟩

theorem shift_expand (a b c d q r : ℂ) :
    (a-q*b)*(c-r*d) = a*c - q*(b*c) - r*(a*d) + q*r*(b*d) := by ring

theorem shift_masses {ι : Type*} (I : Finset ι) (x y : ι → ℝ) (R : ℝ)
    (hx : ∀ i ∈ I, 0 ≤ x i) (hy : ∀ i ∈ I, y i ≤ R*x i) :
    ∑ i ∈ I, y i * x i ≤ R * ∑ i ∈ I, x i ^ 2 := by
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [sq, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (hy i hi) (hx i hi)

theorem shift_fourier {ι : Type*} [Fintype ι] (σ : Equiv.Perm ι)
    (u v : ι → ℂ) (z : ℂ) (h : ∀ i, v (σ i) = z * v i) :
    (1-z) * ∑ i, u i * v i = ∑ i, (u (σ i)-u i) * v (σ i) := by
  simp only [sub_mul, sum_sub_distrib]
  rw [Equiv.sum_comp σ (fun i => u i * v i), one_mul, mul_sum]
  congr 1
  refine sum_congr rfl fun i _ => ?_
  rw [h]
  ring

theorem shift_small {x y s : ℝ} (hx : x ≤ 1/16) (hy : y ≤ 1/16)
    (hs : s ≤ 0.528) : s+x+y ≤ 0.653 ∧ s+1/3 < 0.862 := by
  constructor <;> linarith

theorem shift_band_nums :
    (2*0.510-15/16 : ℝ) = 0.0825 ∧
    (103/32*(0.510+3/32)-2 : ℝ) < -0.056 ∧
    (2*0.510-7/8 : ℝ) - 0.0825 = 1/16 := by norm_num

#print axioms shift_vanish
#print axioms shift_expand
#print axioms shift_masses
#print axioms shift_fourier
#print axioms shift_small
#print axioms shift_band_nums
end B33
