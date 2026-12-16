import Mathlib

namespace B33

theorem ra_lift {R : Type*} [CommRing R] (c b a d t v M : R) :
    M*c*a + M*b*t + d*(M*v) = M*(c*a+b*t+d*v) := by ring

theorem ra_mul {R : Type*} [CommRing R]
    (c e d a b r t x y v w : R) :
    (c*a+e*r+d*v)*y+(c*b+e*t+d*w)*x =
      c*(a*y+b*x)+e*(r*y+t*x)+d*(v*y+w*x) := by ring

theorem ra_phase {R : Type*} [CommRing R] (s z d i j : R) (hi : d*i=1) :
    (s+d*z)*(i*j) = s*(i*j)+z*j := by
  linear_combination z*j*hi

theorem ra_stabilizer {R : Type*} [CommRing R] (d i : R) (h : d*i=1) :
    d*(d*i^2)=1 ∧ d*i=1 := by
  refine ⟨?_,h⟩
  linear_combination (d*i+1)*h

theorem ra_character {R : Type*} [CommRing R] (t d i : R)
    (h : d*i=1) : (d*t)*i=t := by
  linear_combination t*h

theorem ra_norm {ι : Type*} (s : Finset ι) (x y : ι → ℝ) :
    (∑ i ∈ s, x i * y i)^2 ≤ (∑ i ∈ s, x i^2)*(∑ i ∈ s, y i^2) :=
  Finset.sum_mul_sq_le_sq_mul_sq s x y

theorem ra_mass {ι : Type*} (s : Finset ι) (x : ι → ℝ) (m : ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hm : ∀ i ∈ s, x i ≤ m) :
    (∑ i ∈ s, x i^2) ≤ m*(∑ i ∈ s, x i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => by rw [sq]; exact mul_le_mul_of_nonneg_right (hm i hi) (hx i hi)

theorem ra_size : (66:ℚ)+(85-175.8)/2=20.6 ∧
    (66:ℚ)+(85-175.8)/2 > 2.95 := by norm_num

#print axioms ra_lift
#print axioms ra_mul
#print axioms ra_phase
#print axioms ra_stabilizer
#print axioms ra_character
#print axioms ra_norm
#print axioms ra_mass
#print axioms ra_size
end B33
