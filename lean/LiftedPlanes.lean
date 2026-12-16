import Mathlib

namespace B33

theorem lp_reduction {x y z b c u v w : ℤ}
    (h : u*x+v*y+w*z=1) {d : ℤ}
    (h₁ : d ∣ x-z*b) (h₂ : d ∣ y-z*c) :
    d ∣ z*(u*b+v*c+w)-1 := by
  obtain ⟨i,hi⟩ := h₁
  obtain ⟨j,hj⟩ := h₂
  use -(u*i+v*j)
  linear_combination h-u*hi-v*hj

theorem lp_plane {r s t x y z b c : ℤ} (hp : r*x+s*y+t*z=0) :
    z*(r*b+s*c+t) = -(r*(x-z*b)+s*(y-z*c)) := by
  linear_combination hp

theorem lp_shift {x y z r s t i j k e h : ℤ} (he : e ≠ 0)
    (hp : r*x+s*y+t*z=0) :
    e*h ∣ r*(x+e*i)+s*(y+e*j)+t*(z+e*k) ↔ h ∣ r*i+s*j+t*k := by
  have eq : r*(x+e*i)+s*(y+e*j)+t*(z+e*k)=e*(r*i+s*j+t*k) := by
    linear_combination hp
  rw [eq, mul_dvd_mul_iff_left he]

theorem lp_gain {a : ℝ} (ha : 0 < a) (hb : a < 2/13) :
    a < min (2*a) (min (1/104+13*a/8) (2/13)) := by
  simp only [lt_min_iff]
  exact ⟨by linarith, by linarith, hb⟩

theorem lp_two {a t u v : ℝ} (ht : t < 1/13)
    (hu : u ≤ t-a/2) (hv : v ≤ min 0 u)
    (he : a < 2/13 → v < u) : -u+3*v/2 < 0 := by
  obtain ⟨h₁,h₂⟩ := le_min_iff.mp hv
  by_cases h : a < 2/13
  · linarith [he h]
  · linarith

theorem lp_one {a t u v : ℝ} (ht : t < 1/13)
    (hu : u ≤ t-a/2) (hv : v ≤ min 0 u)
    (he : a < 2/13 → v < u) : a/2-t+3*v/2 < 0 := by
  obtain ⟨h₁,h₂⟩ := le_min_iff.mp hv
  by_cases h : a < 2/13
  · linarith [he h]
  · linarith

theorem lp_range {m : ℝ} (hl : 2/13 < m) (hh : m < 5/26) :
    0 < 2*m-4/13 ∧ 2*m-4/13 < 1/13 ∧ 4*m < 1 ∧ 3*m < 1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.lp_reduction
#print axioms B33.lp_plane
#print axioms B33.lp_shift
#print axioms B33.lp_gain
#print axioms B33.lp_two
#print axioms B33.lp_one
#print axioms B33.lp_range
