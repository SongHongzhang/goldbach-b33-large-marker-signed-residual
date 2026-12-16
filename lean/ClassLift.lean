import Mathlib

namespace B33

theorem cl_projection {R : Type*} [CommRing R] {s t y : R}
    (h : t + s*y = 0) (hy : y = -1) : t = s := by
  rw [hy] at h
  linear_combination h

theorem cl_common {i k m : ℕ} (hc : Nat.Coprime i k)
    (hd : i^3 ∣ m*k) : i^3 ∣ m :=
  (hc.pow_left 3).dvd_of_dvd_mul_right hd

theorem cl_split {R : Type*} [CommRing R] {s t y b F : R} (k : R)
    (h : t+s*y=F*b) : t+s*(y+F*k)=F*(b+s*k) := by
  linear_combination h

theorem cl_collision {R : Type*} [CommRing R] {u v e f a b : R}
    (he : e*a=1) (hf : f*b=1) (h : u*a=v*b) : u*f=v*e := by
  linear_combination e*f*h - u*f*he + v*e*hf

theorem cl_error {R : Type*} [CommRing R] {u v e f a : R}
    (h : u*f=v*e) (hv : u=v) (ha : u*a=1) : f=e := by
  linear_combination a*h - a*e*hv - (f-e)*ha

theorem cl_count {E H h d : ℝ} (hh : h ≠ 0) (hd : d ≠ 0) (hH : H ≠ 0) :
    (1+E/h)*(1+H*h/d)/H=(1+E/h)/H+h/d+E/d := by
  field_simp
  ring

theorem cl_gain {j g e h d : ℝ} (hj : 0 < j) (hg : 0 < g) (hd : 0 < d)
    (he : 0 ≤ e) (hh : h*j^2 ≤ d*g^2) (hc : j^3 ≤ d*g^3) :
    (h/d+e/d)/g ≤ g/j^2+e*g^2/j^3 := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hh hj.le, mul_le_mul_of_nonneg_left hc he]

theorem cl_size {q s E : ℝ} (hq : |q-85| ≤ 0.0001)
    (hs : s ≤ 8.35) (he : E ≤ 10.39) :
    q/2+E+0.07 < 175.93-q-s ∧ E < q ∧ 175.93-q-s > 82 := by
  rw [abs_le] at hq
  exact ⟨by linarith, by linarith, by linarith⟩

theorem cl_budget {q j w g E : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hw : 0 ≤ w) (he : E ≤ 10.39) :
    (g ≤ 7.54 → g-2*j < -7.52 ∧ E+2*g-3*j < -7.52) ∧
    (7.54 ≤ g → -g < -7.52) ∧
    E-(q-j) < -7.52 ∧
    q-j-(w+3*j+41.7)+8.35-7.52 < 0.14 := by
  simp only [abs_le] at *
  refine ⟨fun h => ⟨?_, ?_⟩, fun h => ?_, ?_, ?_⟩ <;> linarith

#print axioms cl_projection
#print axioms cl_common
#print axioms cl_split
#print axioms cl_collision
#print axioms cl_error
#print axioms cl_count
#print axioms cl_gain
#print axioms cl_size
#print axioms cl_budget
end B33
