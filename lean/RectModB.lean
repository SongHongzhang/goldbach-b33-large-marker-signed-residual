import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem brectmod_phase {𝕜 : Type*} [Field 𝕜] (a h t m : 𝕜)
    (ha : a ≠ 0) :
    t^2/(h^2*m)=(a*t)^2/((a*h)^2*m) := by
  rw [mul_pow, mul_pow, mul_assoc, mul_div_mul_left _ _ (pow_ne_zero 2 ha)]

theorem brectmod_cross (w v u g : ℝ)
    (h : g/u ≤ w-v) (hu : 0 < u) :
    g ≤ w*u-v*u := by
  have t := (div_le_iff₀ hu).mp h
  linarith

theorem brectmod_small (p u g k : ℝ)
    (hp : 0 < p) (hu : 0 ≤ u) (hg : 0 ≤ g) (hk : p ≤ k) (hl : u ≤ k) :
    p^2*u*(g/p) ≤ k^2*g := by
  have f := mul_le_mul hk hl hu (hp.le.trans hk)
  rw [show p^2*u*(g/p)=p*u*g by field_simp]
  simpa [pow_two] using mul_le_mul_of_nonneg_right f hg

theorem brectmod_hs (r x y : ℝ) (hx : 0 ≤ x) (h : y ≤ r) :
    x*y ≤ r*x := by simpa [mul_comm] using mul_le_mul_of_nonneg_left h hx

theorem brectmod_budget (q m t h k : ℝ) (ht : t ≠ 0)
    (hh : h ≠ 0) (hk : k ≠ 0) :
    (q*k^3+q^2*k+q*t*k*m)/(t^2*h*k^4) =
    q/(t^2*h*k)+q^2/(t^2*h*k^3)+q*m/(t*h*k^3) := by
  field_simp

theorem brectmod_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :

    d+27 < x ∧ k < 40.7 ∧
    p-l+(x+40.7-27-d-2*k)/2 < -0.10 ∧
    p-l+(x+70.7-(x-d-0.05)/2-d-3*k)/2 < -0.10 ∧
    p-l+(2*x-(x-d-0.05)-d-3*k)/2 < -0.10 ∧
    p-l+(x-d-27-k)/2 < -0.10 ∧
    p-l+(0.05-k)/2 < -0.10 ∧
    p-l+(x-3*k)/2 < -0.10 ∧ p-l-k/2 < -0.10 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brectmod_phase
#print axioms B33.brectmod_cross
#print axioms B33.brectmod_small
#print axioms B33.brectmod_hs
#print axioms B33.brectmod_budget
#print axioms B33.brectmod_window
