import Mathlib

namespace B33
open Finset

theorem dc_expansion {E : Type*} [AddCommGroup E]
    (b : E →+ E →+ ℝ) (x y a c : E) :
    b (x-a) (y-c) = b x y - b x c - b a y + b a c := by
  simp only [map_sub, AddMonoidHom.sub_apply]
  ring

theorem dc_weighted {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    {t : ℝ} (ha : ∀ i ∈ s, a i ≤ t) (hb : ∀ i ∈ s, 0 ≤ b i) :
    ∑ i ∈ s, a i * b i ≤ t * ∑ i ∈ s, b i := by
  rw [mul_sum]
  exact sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (ha i hi) (hb i hi))

theorem dc_heavy {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    {t m : ℝ} (ha : ∀ i ∈ s, t ≤ a i) (hs : ∑ i ∈ s, a i ≤ m) :
    s.card * t ≤ m := by
  have h := sum_le_sum ha
  simpa only [sum_const, nsmul_eq_mul] using h.trans hs

theorem dc_overlap {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    {H r t : ℝ} (hh : (s.card : ℝ) ≤ H^2)
    (ht : ∑ i ∈ s, a i^2 ≤ H^2*t*r) :
    (∑ i ∈ s, a i)^2 ≤ H^4*t*r := by
  have h : (∑ i ∈ s, a i)^2 ≤ s.card * ∑ i ∈ s, a i^2 := by
    simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
      sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  refine h.trans ?_
  convert mul_le_mul hh ht (by positivity) (sq_nonneg H) using 1
  ring

theorem dc_budget {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    let n := 2*q-t+0.01
    let h := q-j
    let r := (13.1 : ℝ)
    let l := (-23.5 : ℝ)
    0.01+(q+r-l-h-n)/2 < -5.18 ∧
    0.01+(l+r)/2 < -5.18 ∧
    (q-h-n)/2 < l/2 ∧ -r/2 < -6.54 ∧
    t-q-2*j < 5.01 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms dc_expansion
#print axioms dc_weighted
#print axioms dc_heavy
#print axioms dc_overlap
#print axioms dc_budget
end B33
