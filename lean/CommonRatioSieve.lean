import Mathlib

namespace B33

open Finset

theorem common_spacing {q a b u v : ℝ}
    (hq : 0 < q) (ha : 0 < a) (hb : 0 < b)
    (h : 1 ≤ |u*b-v*a|) :
    1/(q*a*b) ≤ |u/(q*a)-v/(q*b)| := by
  rw [show u/(q*a)-v/(q*b) = (u*b-v*a)/(q*a*b) by field_simp,
    abs_div, abs_of_pos (show 0 < q*a*b by positivity)]
  exact div_le_div_of_nonneg_right h (by positivity)

theorem common_count {j k g e : ℝ} (hg : 0 < g) (he : 0 < e) :
    (g/e)*(j/g)*(k/g) = j*k/(g*e) := by
  field_simp

theorem common_moment {m n q j u : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (hu : u ≤ 8) :
    let b := n+m-3*q/2-2*j-u/2
    let f := q+2*j-u
    b+11*5.03+max (u-2*j) (f-6*(f-m)) ≤ -0.11 ∧
    (u ≤ 2 → b+9*6.48+max (u-2*j) (f-5*(f-m)) ≤ -0.13) ∧
    (u ≤ 0.25 → b+9*6.58+max (u-2*j) (f-5*(f-m)) ≤ -0.13) := by
  simp only [abs_le] at *
  refine ⟨?_,?_,?_⟩
  · rw [add_max]; apply max_le <;> linarith
  · intro h
    rw [add_max]; apply max_le <;> linarith
  · intro h
    rw [add_max]; apply max_le <;> linarith

theorem common_small {m n q j t u : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002)
    (ht : t ≤ 0.05) (hu : 0.125 ≤ u) :
    2*j-u+(m+t+n)-(2*q+4*j-m) ≤ -0.06 ∧
    2*j-u+(2*n+(q+j)/2)-(2*q+4*j-m) ≤ -0.1 := by
  simp only [abs_le] at *
  constructor <;> linarith

#print axioms common_spacing
#print axioms common_count
#print axioms common_moment
#print axioms common_small
end B33
