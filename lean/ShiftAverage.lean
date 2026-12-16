import Mathlib

namespace B33

theorem shift_crt {F : Type*} [Field F] {j z u a : F} (hj : j ≠ 0) :
    a / (j^2 * (j*z+u)) = (a/j^3)/(z+u/j) := by
  have h (b c : F) : a/b/c = a/(b*c) := by
    simp only [div_eq_mul_inv, mul_inv_rev]
    ac_rfl
  rw [h, show j^3 * (z+u/j) = j^2 * (j*z+u) by field_simp]

theorem shift_fraction {F : Type*} [Field F] {j k u v : F}
    (hj : j ≠ 0) (hk : k ≠ 0) :
    v/k - u/j = (v*j-u*k)/(j*k) := by
  field_simp

theorem shift_budget {m q j n : ℝ}
    (hm : |m-80| ≤ 0.002) (hq : |q-85| ≤ 0.002)
    (hj : |j-11| ≤ 0.002) (hn : |n-32| ≤ 0.002) :
    2*j+n ≤ 54.01 ∧ 4*j+2*n-q/2 ≤ 65.52 ∧
    q+5*j-m ≥ 59.98 ∧ m-q+2 ≤ -2.99 ∧ 2*j+2 < q := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

theorem shift_cost {a b c : ℝ} (ha : a ≤ 65.52)
    (hb : b ≥ 59.98) (hc : c ≤ -2.99) :
    a+2*c ≤ b-0.44 := by linarith

theorem shift_scale {q j m : ℝ} (hq : 0 < q) (hj : 0 < j) (hm : 0 < m) :
    q/j * (q*j^5/m) = (q*j^2)^2/m := by
  field_simp

theorem shift_moment {q x : ℝ} (hq : q ≠ 0) :
    (q*(q*x-1)-1)/q^2 = x-1/q-1/q^2 := by
  field_simp

#print axioms shift_crt
#print axioms shift_fraction
#print axioms shift_budget
#print axioms shift_cost
#print axioms shift_scale
#print axioms shift_moment
end B33
