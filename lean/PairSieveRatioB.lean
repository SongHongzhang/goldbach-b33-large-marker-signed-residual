import Mathlib

namespace B33

theorem bratsv_crt (p r i j a b m n : ℤ)
    (h : i*b-a*j = p*m) (k : i*b-a*j = r*n)
    (hp : IsCoprime p r) :
    p*r ∣ i*b-a*j := by
  obtain ⟨x,y,e⟩ := hp
  refine ⟨x*n+y*m, ?_⟩
  linear_combination (i*b-a*j)*(-e) + x*p*k + y*r*h

theorem bratsv_small (p r z : ℤ)
    (h : p*r ∣ z) (hz : |z| < p*r) : z = 0 := by
  by_contra hn
  have hd : p*r ∣ |z| := by
    rcases le_total 0 z with ha | ha
    · rwa [abs_of_nonneg ha]
    · rw [abs_of_nonpos ha]
      exact dvd_neg.mpr h
  exact (not_le.mpr hz) (Int.le_of_dvd (abs_pos.mpr hn) hd)

theorem bratsv_split {ι : Type*} (S : Finset ι)
    (a b c d : ℂ) (g : ι → ℂ) (h : ∑ i ∈ S, g i = 0) :
    ∑ i ∈ S, a*b*c*d*g i = 0 := by
  rw [← Finset.mul_sum, h, mul_zero]

theorem bratsv_bound (p m r : ℝ) (hp : 0 ≤ p) (hm : 0 ≤ m)
    (h : r^2 ≤ p) (k : r^2 ≤ m) :
    (r*(Real.sqrt p+r)*(Real.sqrt m+r))^2 ≤ 16*r^2*p*m := by
  have h1 : (Real.sqrt p+r)^2 ≤ 4*p := by
    nlinarith [Real.sq_sqrt hp, sq_nonneg (Real.sqrt p-r)]
  have h2 : (Real.sqrt m+r)^2 ≤ 4*m := by
    nlinarith [Real.sq_sqrt hm, sq_nonneg (Real.sqrt m-r)]
  rw [mul_pow, mul_pow]
  calc
    _ ≤ r^2 * (4*p) * (4*m) := by gcongr
    _ = _ := by ring

theorem bratsv_scale (l : ℝ) (h : l ≤ 11) :
    let p : ℝ := 22
    let m : ℝ := 163/10
    let r : ℝ := 57/10
    2*l ≤ p ∧ 2*l ≤ m+r ∧ 2*r < m ∧ 2*r < p ∧
    r+(p+m)/2 < 249/10 ∧ 2*p+2*m+r = 823/10 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bratsv_crt
#print axioms B33.bratsv_small
#print axioms B33.bratsv_split
#print axioms B33.bratsv_bound
#print axioms B33.bratsv_scale
