import Mathlib

namespace B33

open Finset

theorem overlap_lattice {t u s d p a g : ℝ}
    (ht : 0 < t) (hu : 0 < u) (hs : 0 < s)
    (hd : 0 < d) (hp : 0 < p) (ha : 0 < a)
    (h : d*g=p*a) :
    t/s*(u/s)*(s/d) = g/s/((p/t)*(a/u)) := by
  field_simp
  nlinarith

theorem overlap_mix {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    (f : ι → ι → ℝ) (u : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hm : ∑ i ∈ s, w i = 1)
    (h : ∀ i ∈ s, ∀ j ∈ s, u ≤ f i j) :
    u ≤ ∑ i ∈ s, ∑ j ∈ s, w i * w j * f i j := by
  calc
    u = ∑ i ∈ s, ∑ j ∈ s, w i * w j * u := by
      simp only [← sum_mul, ← mul_sum, hm, mul_one, one_mul]
    _ ≤ _ := sum_le_sum fun i hi => sum_le_sum fun j hj =>
      mul_le_mul_of_nonneg_left (h i hi j hj) (mul_nonneg (hw i hi) (hw j hj))

theorem overlap_variation {s d : ℝ} (hd : 0 < d)
    {f g e : ℝ} (hf : |f-s/d*g| ≤ e)
    (hg : 2*e*d ≤ s*g) : s/d*g/2 ≤ f := by
  have h1 : 2*e ≤ s/d*g := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hd]
    exact hg
  linarith [(abs_le.mp hf).1]

theorem overlap_budget {m q j t u n : ℝ}
    (hm : |m-80| ≤ 0.002) (hq : |q-85| ≤ 0.002)
    (hj : |j-11| ≤ 0.002) (ht : t ≤ 10.9) (hu : u ≤ 10.9)
    (hn : |n-32| ≤ 0.002) :
    1.18 ≤ q+2*j-m-4-t-u ∧
    2*j+2*n+q/2+j-6-(2*q+4*j-m) ≤ -0.48 := by
  simp only [abs_le] at *
  constructor <;> linarith

#print axioms overlap_lattice
#print axioms overlap_mix
#print axioms overlap_variation
#print axioms overlap_budget
end B33
