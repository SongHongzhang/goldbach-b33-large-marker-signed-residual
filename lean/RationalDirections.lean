import Mathlib

namespace B33
open Finset

theorem rd_triangle {ι κ ν : Type*} (I : Finset ι) (J : Finset κ) (K : Finset ν)
    (a : ι → κ → ℝ) (b : ι → ν → ℝ) (c : κ → ν → ℝ) :
    (∑ p ∈ I ×ˢ J, a p.1 p.2 * (∑ k ∈ K, b p.1 k * c p.2 k)) ^ 2 ≤
    (∑ p ∈ I ×ˢ J, a p.1 p.2 ^ 2) *
      ((∑ i ∈ I, ∑ k ∈ K, b i k ^ 2) * (∑ j ∈ J, ∑ k ∈ K, c j k ^ 2)) := by
  refine (sum_mul_sq_le_sq_mul_sq (I ×ˢ J) (fun p => a p.1 p.2)
    (fun p => ∑ k ∈ K, b p.1 k * c p.2 k)).trans ?_
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [sum_product, sum_mul]
  refine sum_le_sum fun i _ => ?_
  rw [mul_sum]
  exact sum_le_sum fun j _ => sum_mul_sq_le_sq_mul_sq K (b i) (c j)

theorem rd_edges (a b c d e f : ℤ) :
    (e*f*a)*c*d = (d*e*c)*f*a ∧ (d*f*b)*a*e = (e*f*a)*d*b ∧
    (d*e*c)*b*f = (d*f*b)*e*c := by
  constructor
  · ring
  constructor <;> ring

theorem rd_primitive {x y z r s t u v w : ℤ} (h : x*r+y*s+z*t=0)
    (k : x*u+y*v+z*w=0) :
    x*(r*v-s*u)=z*(s*w-t*v) ∧ y*(s*w-t*v)=x*(t*u-r*w) := by
  constructor
  · linear_combination v*h-s*k
  · linear_combination w*h-t*k

theorem rd_line {x y z r s t : ℤ} (h : x*r+y*s+z*t=0)
    (a b c : ℤ) (ha : a*x+b*y+c*z=1) (u v w : ℤ)
    (k : x*u+y*v+z*w=0) :
    x ∣ s*w-t*v := by
  have e := rd_primitive h k
  use a*(s*w-t*v)+b*(t*u-r*w)+c*(r*v-s*u)
  linear_combination -(s*w-t*v)*ha+b*e.2-c*e.1

theorem rd_cost {m h : ℝ} (hu : m < 5/26)
    (hp : 0 < h) (hc : 3*h < 2*m-4/13) :
    3*m-1/2 < 2*m-4/13 ∧ m-2/13 < 2*m-4/13 ∧
    2*h-2/39 < 0 ∧ h < 2*m-4/13 ∧
    2*(9/13)/3 + 1/3 - (1+9/13)/2 = (-2/39:ℝ) := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem rd_cut {m h : ℝ} (hp : 0 < h) (hc : 3*h < 2*m-4/13) :
    3*h < 2*m-4/13 ∧ h-3*h/2 < 0 ∧ 2*(m-h)+h < 2*m := by
  refine ⟨hc,?_,?_⟩ <;> linarith

end B33
#print axioms B33.rd_triangle
#print axioms B33.rd_edges
#print axioms B33.rd_primitive
#print axioms B33.rd_line
#print axioms B33.rd_cost
#print axioms B33.rd_cut
