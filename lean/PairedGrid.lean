import Mathlib

namespace B33

theorem pg_det {R : Type*} [CommRing R] (h u y a b s : R) :
    b*(h*u+s*a)-a*(h*y+s*b) = h*(u*b-y*a) := by ring

theorem pg_divides {h u y a b s m : ℤ} (hv : m ∣ h*u+s*a)
    (hc : m ∣ h*y+s*b) : m ∣ h*(u*b-y*a) := by
  rw [← pg_det h u y a b s]
  exact dvd_sub (dvd_mul_of_dvd_right hv b) (dvd_mul_of_dvd_right hc a)

theorem pg_unique {F : Type*} [Field F] {v c a b s t : F}
    (hab : a ≠ 0 ∨ b ≠ 0) (hvs : v+s*a = 0) (hcs : c+s*b = 0)
    (hvt : v+t*a = 0) (hct : c+t*b = 0) : s = t := by
  rcases hab with ha | hb
  · exact mul_right_cancel₀ ha (add_left_cancel (hvs.trans hvt.symm))
  · exact mul_right_cancel₀ hb (add_left_cancel (hcs.trans hct.symm))

theorem pg_step {F : Type*} [Field F] {r l b i k : F}
    (hr : r ≠ 0) (hl : i*l+k*b = 1) : r*l ≠ 0 ∨ b ≠ 0 := by
  by_cases hb : b = 0
  · left
    refine mul_ne_zero hr ?_
    intro hz
    simp [hb,hz] at hl
  exact Or.inr hb

theorem pg_layer {R : Type*} [CommRing R] {v w i k : R}
    (hv : v*i=1) (hw : w*k=1) :
    (-w*i)*(-v*k)=1 ∧ w+v*(-w*i)=0 ∧ v+w*(-v*k)=0 ∧
    ∀ y : R, w+v*y=0 → y= -w*i := by
  refine ⟨?_,?_,?_,?_⟩
  · calc
      _ = (v*i)*(w*k) := by ring
      _ = 1 := by rw [hv,hw,one_mul]
  · linear_combination -w * hv
  · linear_combination -v * hw
  · intro y hy
    linear_combination i * hy - y * hv

theorem pg_density {a b d : ℝ} (hm : a*d > b)
    {n : ℝ} (hn : |n-a*d| ≤ b) : 0 < n := by
  have h := (abs_le.mp hn).1
  linarith

theorem pg_budget {q j t : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) :
    let v := 3*q-t-3*j
    v-3*j-0.2 < q ∧ 3*j+0.4+2*q-2*v < -16.59 ∧
    5*(175.9+3*j+0.4-2*v) < -4*j ∧
    700*(175.9+4*j+0.01-2*v) < -5*j := by
  simp only [abs_le] at *
  refine ⟨by linarith,by linarith,by linarith,by linarith⟩

#print axioms pg_det
#print axioms pg_divides
#print axioms pg_unique
#print axioms pg_step
#print axioms pg_layer
#print axioms pg_density
#print axioms pg_budget
end B33
