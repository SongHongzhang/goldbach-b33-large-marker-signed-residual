import Mathlib

namespace B33

theorem shear_point {α : Type*} [CommRing α] (p t h : α) :
    h*(p*t) = p*(h*t) := by ring

theorem shear_shift {u v a b j r c e : ℤ}
    (hu : u = e+j*r*a) (hv : v = e+j*r*b) (hc : c = a-b) :
    a*v - b*u = e*c ∧ u-v = j*r*c := by
  rw [hu, hv, hc]
  constructor <;> ring

theorem shear_cycle (u v w a b c : ℤ) :
    w*((a-b)*u*v) + u*((b-c)*v*w) + v*((c-a)*w*u) = 0 := by
  ring

theorem shear_frequency {u v d p s h : ℤ}
    (he : d = p*h + s*u*v) : p ∣ d - s*u*v := by
  exact ⟨h, by linarith⟩

theorem shear_local {K : Type*} [Field K] {j r p b k h : K}
    (hr : r ≠ 0) (hj : j ≠ 0) (hh : h ≠ 0) (hp : p = r) :
    b*(r*k)/(j^2*(p*h)) = b*k/(j^2*h) := by
  rw [hp]
  field_simp

theorem shear_neg {x L : ℝ} (h : -L ≤ x) : -x^3 ≤ L*x^2 := by
  nlinarith [mul_nonneg (show 0 ≤ x+L by linarith) (sq_nonneg x)]

theorem shear_budget {q j t p r : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hp : 0 ≤ p) (hr : 0 ≤ r) (h : p+r ≤ 41.9) :
    let k := q-j-r
    let u := 2*q-t-p
    let l := t-q+p
    l-k < -5.09 ∧ k > 32.09 ∧ u > 16.09 ∧
    k+u-q > 5.09 ∧ 4*(t-q-2*j) < 20.01 ∧
    (p+r ≤ 31.9 → l-k < -15.09) := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals intros
  all_goals linarith

#print axioms shear_point
#print axioms shear_shift
#print axioms shear_cycle
#print axioms shear_frequency
#print axioms shear_local
#print axioms shear_neg
#print axioms shear_budget
end B33
