import Mathlib

namespace B33

theorem sm_boxes {α r : ℝ} (ha : 1/4 < α) (hb : α ≤ 6/7)
    (hr : 3*r+α ≤ 6/7 ∨ r ≤ 1/100) :
    let m := 3/10-α/3
    let a := α/3-1/25
    r ≤ m ∧ 1/70 ≤ m ∧ 43/1000 < a ∧ m+a+1/200 = 265/1000 ∧
      a+2/1000 < 248/1000 ∧ 87/1000 < a+27/100-α/2 := by
  dsimp
  rcases hr with h | h <;> refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem sm_collision {K : Type*} [Field K] {x a d u v : K} (ha : a ≠ 0)
    (h : x + a*u = d) (h' : x + a*v = d) : u = v := by
  apply mul_left_cancel₀ ha
  exact add_left_cancel (h.trans h'.symm)

theorem sm_progression {m d a b t : ℤ} (h : d ∣ m-a*t) :
    d ∣ m+a*d*b-a*t := by
  convert dvd_add h (dvd_mul_of_dvd_left (dvd_mul_left d a) b) using 1
  ring

theorem sm_normalize {K : Type*} [Field K] (m a b d u : K) (ha : a ≠ 0) :
    (m+a*d*b+a*u)/a = m/a+(d*b+u) := by
  field_simp
  ring

theorem sm_moment (P U B : ℝ) (hu : 0 < U) (hb : 0 < B) (hp : 0 < P) (l : ℕ) :
    (U*(1+U/P)) * (P*B^l + Real.sqrt P*B^(2*l)) / (U^2*B^(2*l)) =
    (1/U+1/P)*(P/B^l + Real.sqrt P) := by
  rw [pow_mul' B 2 l]
  field_simp

theorem sm_power {α a k : ℝ} (ha : 1/4 < α) (hb : α ≤ 6/7)
    (hk : 27/100 ≤ k) (hx : α/3-1/25 = a) :
    α-1000*(1/1000) < α/2 ∧ α/2-(a+k) < -87/1000 ∧
      α/2-α < -87/1000 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sm_lone {α x y : ℝ} (h : 3*α+x ≤ 6/7) (hp : 1/4 < α)
    (hx : 0 ≤ x) (hy : y ≤ x) :
    α ≤ 2/7 ∧ y < 3/28 ∧ y < 1/4 ∧ 4*α > 6/7 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.sm_boxes
#print axioms B33.sm_collision
#print axioms B33.sm_progression
#print axioms B33.sm_normalize
#print axioms B33.sm_moment
#print axioms B33.sm_power
#print axioms B33.sm_lone
