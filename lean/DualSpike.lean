import Mathlib

namespace B33
open Finset
open scoped ComplexConjugate

theorem spike_sign (a t : ℂ) : ‖t‖ ≤ ‖a+t‖ ∨ ‖t‖ ≤ ‖a-t‖ := by
  have h := norm_sub_le (a+t) (a-t)
  rw [show a+t-(a-t) = 2*t by ring, norm_mul] at h
  norm_num at h
  by_contra! e
  linarith

theorem spike_row {ι : Type*} (s : Finset ι) (v : ι → ℂ) :
    ∑ i ∈ s, conj (v i) * v i = ((∑ i ∈ s, ‖v i‖ ^ 2 : ℝ) : ℂ) := by
  rw [Complex.ofReal_sum]
  apply sum_congr rfl
  intro i _
  rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]

theorem spike_jacobi {K : Type*} [Field K] {s z : K}
    (hs : s ≠ 0) (hz : z ≠ 0) (hw : 1-z ≠ 0) :
    1/(s*z) + 1/(s*(1-z)) = 1/(s*z*(1-z)) := by
  field_simp
  ring

theorem spike_density {t k m : ℝ} (hm : 0 < m) (ht : t ≤ m)
    (hk : k ≤ m/8) (h : m/2 ≤ t + k) : m/4 ≤ t ∧ t ≤ m := by
  exact ⟨by linarith, ht⟩

theorem spike_cost {x y j r q n : ℝ}
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hr : |r-96| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) (hn : |n-32| ≤ 0.0001) :
    let u := n+r-y
    let c := 2*(x+j+y)+q-4*r
    u-q > 2.99 ∧ c+2*u-x-j > 7.99 ∧
      c+2*n+q+18.9-x-j < -0.09 ∧ c+2*u-x-j-0.1 > 7.89 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms spike_sign
#print axioms spike_row
#print axioms spike_jacobi
#print axioms spike_density
#print axioms spike_cost

end B33
