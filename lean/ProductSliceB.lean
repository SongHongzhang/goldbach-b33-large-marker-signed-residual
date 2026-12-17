import Mathlib

namespace B33

theorem bpslic_cancel {F : Type*} [Field F] (h j k w v : F) (hk : k ≠ 0) :
    h^2*k*w=j^2*k*v ↔ h^2*w=j^2*v := by
  rw [mul_right_comm (h^2) k w, mul_right_comm (j^2) k v]
  exact mul_left_inj' hk

theorem bpslic_fiber (r x y d z m : ℤ) (he : r*x*y-d*(x+y)=z*m) :
    (r*x-d)*(r*y-d)=d^2+r*z*m := by
  linear_combination r*he

theorem bpslic_height (A D : ℝ) (ha : 0 ≤ A) (hd : 0 ≤ D) :
    min (A^2) (D^2) ≤ A*D := by
  rcases le_total A D with h|h
  · exact (min_le_left _ _).trans (by nlinarith)
  · exact (min_le_right _ _).trans (by nlinarith)

theorem bpslic_lift (x m t c : ℝ)
    (hc : x^2 ≤ m*t) (he : t^2 ≤ c) :
    x^4 ≤ m^2*c := by
  calc
    x^4 = (x^2)^2 := by ring
    _ ≤ (m*t)^2 := by gcongr
    _ = m^2*t^2 := by ring
    _ ≤ m^2*c := by gcongr

theorem bpslic_exponents (s : ℝ) (hs : 5599/100 ≤ s) (hu : s ≤ 56) :
    let h := 107-s
    let k := s-16
    let e := fun t : ℝ => 2*t + (3*t-96)/2
    (96+h)/2 < 85 ∧ (96+k)/2 < 85 ∧
    k+(2*h-85+2*k)/2+(e h+96+e k)/4 ≤ 1345/8 ∧
    h+3*k ≤ 171 ∧ 85+22+h+3*k-2*(h+2*k+22)=-28 ∧
    h+3*k - (2*h+4*k-85) = -6 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bpslic_cancel
#print axioms B33.bpslic_fiber
#print axioms B33.bpslic_height
#print axioms B33.bpslic_lift
#print axioms B33.bpslic_exponents
