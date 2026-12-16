import Mathlib

namespace B33

theorem bdtlz_cube (x : ℝ) (hx : 3 ≤ x) :
    x^3 ≤ 5*x*(x-1)*(x-2) := by
  have h : x^2 ≤ 5*((x-1)*(x-2)) := by nlinarith [sq_nonneg (x-3)]
  linarith [mul_le_mul_of_nonneg_left h (show 0 ≤ x by linarith)]

theorem bdtlz_pay (t h : ℝ) (ht : 3 ≤ t) (hh : 2 ≤ h) :
    t*h*(h-1) ≤ 5*t*(t-1)*(t-2)+5*h*(h-1)*(h-2) := by
  have tn : 0 ≤ t := by linarith
  have hn : 0 ≤ h := by linarith
  have g : t*h*(h-1) ≤ t*h^2 := by nlinarith [mul_nonneg tn hn]
  rcases le_total h t with e|e
  · have hp : 0 ≤ 5*h*(h-1)*(h-2) :=
      mul_nonneg (mul_nonneg (by positivity) (by linarith)) (by linarith)
    linarith [bdtlz_cube t ht, mul_le_mul_of_nonneg_left (mul_self_le_mul_self hn e) tn]
  · have hp : 0 ≤ 5*t*(t-1)*(t-2) :=
      mul_nonneg (mul_nonneg (by positivity) (by linarith)) (by linarith)
    linarith [bdtlz_cube h (ht.trans e), mul_le_mul_of_nonneg_right e (sq_nonneg h)]

theorem bdtlz_dual {F : Type*} [Field F] (e c f E C G x y z u v w : F)
    (hx : e*x-c*y-z = -f) (hu : e*u-c*v-w = -f)
    (hX : E*x-C*y-z = -G) (hU : E*u-C*v-w = -G) :
    (e-E)*(x-u)=(c-C)*(y-v) ∧ f-G=(c-C)*y-(e-E)*x := by
  constructor
  · linear_combination hx-hu-hX+hU
  · linear_combination hx-hX

theorem bdtlz_sum {ι : Type} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i*b i)^2 ≤ (∑ i ∈ s, (a i)^2) * ∑ i ∈ s, (b i)^2 :=
  Finset.sum_mul_sq_le_sq_mul_sq s a b

theorem bdtlz_balance (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let k := s-16
    let m := 2*k-22
    let p := 4*k-85
    let z := 129-2*k
    0 < z ∧ z < 2*k ∧ 2*(k-z/2) = 2*m-85 ∧ 0 < 2*m-85 ∧
    2*p-44-(k-z/2) = 3*p/2-22 ∧
    44+(2*m+4*m-85)/2-85 = 3*p/2-22 ∧
    107+4*5.1-p/2-22 ≤ 67.92 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdtlz_cube
#print axioms B33.bdtlz_pay
#print axioms B33.bdtlz_dual
#print axioms B33.bdtlz_sum
#print axioms B33.bdtlz_balance
