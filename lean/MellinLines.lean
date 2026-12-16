import Mathlib

namespace B33

open Finset

theorem mellin_expand {G : Type*} [Fintype G] (u v e : G → ℂ)
    (f g : G → G → ℂ) (a b : G → ℂ) (A B : ℂ)
    (hf : ∀ y, ∑ i, u i * f i y = a y * A)
    (hg : ∀ y, ∑ j, v j * g j y = b y * B) :
    (∑ i, ∑ j, u i * v j * ∑ y, f i y * g j y * e y) =
      A * B * ∑ y, a y * b y * e y := by
  simp only [mul_sum]
  have h (i : G) : (∑ j, ∑ y, u i * v j * (f i y * g j y * e y)) =
      ∑ y, ∑ j, u i * v j * (f i y * g j y * e y) := sum_comm
  simp_rw [h]
  rw [sum_comm]
  refine sum_congr rfl fun y _ => ?_
  calc
    _ = (∑ i, u i * f i y) * (∑ j, v j * g j y) * e y := by
      simp only [sum_mul, mul_sum]
      rw [sum_comm]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
    _ = _ := by rw [hf, hg]; ring

theorem mellin_sign {x y z : ℂ} (hz : z^2 = 1) :
    x^3 * (z*y)^3 = z * x^3 * y^3 := by
  rw [mul_pow, pow_succ z, hz]
  ring

theorem mellin_line {q x : ℂ} (h : q ≠ 0) (hd : q-1 ≠ 0) :
    1/q^2 - (x-1/q)/(q*(q-1)) = (1-x)/(q*(q-1)) := by
  field_simp
  ring

theorem mellin_scale {q d : ℂ} (h : q ≠ 0) (hd : q-1 ≠ 0) :
    1/q^2 - (q*d-1-1/q-1/q^2)/(q-1) =
      (q+2)/(q*(q-1)) - q*d/(q-1) := by
  field_simp
  ring

theorem mellin_union {q x y d : ℂ} (h : q ≠ 0) (hd : q-1 ≠ 0) :
    (1-x)/(q*(q-1)) + (1-y)/(q*(q-1)) + ((q+2)/(q*(q-1))-q*d/(q-1))
      - 2*((q-2)/(q*(q-1)^2)) =
    (q+1)/(q-1)^2 - (x+y)/(q*(q-1)) - q*d/(q-1) := by
  field_simp
  ring

theorem mellin_cost {m n q j g : ℝ}
    (hm : |m-80| ≤ 0.002) (hn : |n-32| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002) (hg : g ≤ 4) :
    n+3*g/2-(2*q+4*j-m) ≤ -95.98 ∧
    3*j+2*n-q-(2*q+4*j-m) ≤ -121.98 := by
  simp only [abs_le] at *
  constructor <;> linarith

#print axioms mellin_expand
#print axioms mellin_sign
#print axioms mellin_line
#print axioms mellin_scale
#print axioms mellin_union
#print axioms mellin_cost
end B33
