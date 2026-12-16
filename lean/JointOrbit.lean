import Mathlib

namespace B33

theorem jo_change {R : Type*} [CommRing R] (s t x v w : R) (hs : s*t=1) :
    (s*(t*(w+x*v))-x*v=w) ∧ t*((s*w-x*v)+x*v)=w := by
  constructor
  · linear_combination (w+x*v)*hs
  · linear_combination w*hs

theorem jo_scale {R : Type*} [CommRing R] (l₁ l₂ d r₁ r₂ e a b v z : R)
    (hl : l₁*l₂*d=1) (hr : r₁*r₂*e=1) :
    (l₁*e)*((l₂*a*r₁)*(d*z*r₂)-(l₂*b*r₂)*(d*v*r₁))=a*z-b*v := by
  calc
    _ = (l₁*l₂*d)*(r₁*r₂*e)*(a*z-b*v) := by ring
    _ = _ := by rw [hl,hr,one_mul,one_mul]

theorem jo_torus {R : Type*} [CommRing R] {x y u v : R}
    (hx : x*u=1) (hy : y*v=1) :
    v*(y*u)*x=1 ∧ x*(u*y)*v=1 := by
  constructor <;> linear_combination y*v*hx+hy

theorem jo_column {R : Type*} [CommRing R] (x y s t : R)
    (h : s*x+t*y=1) : x*s-(-t)*y=1 := by linear_combination h

theorem jo_power {j : ℝ} (hj : 2 ≤ j) :
    (3/4:ℝ)*(j^5)^2 ≤ (j^5)^2 - (j^4)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ j^2-4 by nlinarith) (show 0 ≤ j^8 by positivity)]

theorem jo_pair {ι κ : Type*} [Fintype ι] [Fintype κ] (x : ι → ℝ)
    (y : κ → ℝ) (c : ℝ) :
    (∑ i, ∑ k, (c*x i*y k)^2) = c^2*(∑ i, (x i)^2)*(∑ k, (y k)^2) := by
  simp only [mul_pow, ← Finset.mul_sum, ← Finset.sum_mul]

theorem jo_sample {a b c d : ℝ} : a*b-c*d=(a-c)*b+c*(b-d) := by ring

theorem jo_budget {q j : ℝ} (hq : |q-85| ≤ 0.0001) (hj : |j-11| ≤ 0.0001) :
    5*j+(4*q-j)/2-175.9 > 43.59 ∧
    5*j+(4*q-j)/2-175.9 > q-7*j-5.05 ∧
    4*j+(4*q-j)/2-175.9 > 32.59 := by
  simp only [abs_le] at *
  exact ⟨by linarith,by linarith,by linarith⟩

#print axioms jo_change
#print axioms jo_scale
#print axioms jo_torus
#print axioms jo_column
#print axioms jo_power
#print axioms jo_pair
#print axioms jo_sample
#print axioms jo_budget
end B33
