import Mathlib

namespace B33
open Finset

theorem tv_cap {d e G : ℝ} (hd : 0 ≤ d) (hg : 0 ≤ G)
    (h : 0.000004 < 0.00995-G-d-e-max d e-(G+d)/3) :
    e < 0.004973 ∧ e < 0.004975 := by
  have h' := le_max_right d e
  constructor <;> linarith

theorem tv_example :
    let a : ℝ := 0.576
    let r : ℝ := 0.5094
    let d : ℝ := 0.0001
    let G := 1.0855-a-r
    let J := G+d
    let X := fun x : ℝ => 0.1381+d+J/3+0.000004 < x ∧ x < 0.14805-G-d
    let Y := fun x : ℝ => 0.2006+d+J/3+0.000004 < x ∧ x < 0.21055-G-d
    0.507 < r ∧ 0.06255 < a-r ∧ 0 < G ∧
    X 0.144 ∧ Y 0.205 ∧ X (0.071+0.073) ∧
    X (0.0698+0.0699) ∧ X (0.0698+0.0700) ∧ X (0.0699+0.0700) ∧
    Y (0.0698+0.0699+0.0700) ∧
    0.05255 < (0.0698 : ℝ) ∧ 0.073 < 0.08555-G ∧
    0.2631+J/3 < min 0.28 (r-0.2097) ∧ 0.28 < a-0.28 := by
  norm_num

theorem tv_second (f : ℝ → ℝ) (x h k : ℝ) :
    f x - f (x+h) - f (x+k) + f (x+h+k) =
      (f (x+h+k) - f (x+k)) - (f (x+h) - f x) := by ring

theorem tv_telescope (f : ℕ → ℝ) (m : ℕ) :
    ∑ i ∈ range m, (f (i+1) - f i) = f m - f 0 := by
  exact sum_range_sub f m

theorem tv_rect {ι : Type*} (S : Finset ι) (p q : ι → ℝ)
    (r : ι → ℝ) (h : ∀ i ∈ S, |p i-q i| ≤ r i) :
    |(∑ i ∈ S, |p i|) - (∑ i ∈ S, |q i|)| ≤ ∑ i ∈ S, r i := by
  rw [← sum_sub_distrib]
  exact (abs_sum_le_sum_abs _ _).trans
    (sum_le_sum fun i hi => (abs_abs_sub_abs_le (p i) (q i)).trans (h i hi))

theorem tv_mass {ι : Type*} (S : Finset ι) (f : ι → ℝ) :
    |∑ i ∈ S, f i| ≤ ∑ i ∈ S, |f i| := by
  exact abs_sum_le_sum_abs _ _

theorem tv_endpoint {f : ℝ → ℝ} {a : ℝ} (ha : f a = 0) :
    f a - f 0 = -f 0 := by rw [ha, zero_sub]

theorem tv_scale (n l c v Y : ℝ) :
    n*l*c*(Y^2/2)*(l*v) = n/2 * (c*v*(l*Y)^2) := by ring

end B33

#print axioms B33.tv_cap
#print axioms B33.tv_example
#print axioms B33.tv_second
#print axioms B33.tv_telescope
#print axioms B33.tv_rect
#print axioms B33.tv_mass
#print axioms B33.tv_endpoint
#print axioms B33.tv_scale
