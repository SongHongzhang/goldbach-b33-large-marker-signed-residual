import Mathlib

namespace B33

theorem ms_compat {R : Type*} [CommRing R] {s t u p y : R}
    (hf : t+s*y=0) (hn : p+u*y=0) : p*s=u*t := by
  linear_combination s*hn-u*hf

theorem ms_same {R : Type*} [CommRing R] {s t u p a : R}
    (h : p*s=u*t) (he : p=u) (hu : a*u=1) : s=t := by
  linear_combination a*h-a*s*he-(s-t)*hu

theorem ms_lcm (a b : ℕ) : Nat.lcm a b * Nat.gcd a b=a*b := by
  rw [mul_comm, Nat.gcd_mul_lcm]

theorem ms_lifts {d F N G L : ℝ} (h : L*G=F*N) (hl : L ≠ 0) (hn : N ≠ 0) :
    d*F/L=d*G/N := by
  field_simp
  linear_combination -d*h

theorem ms_product {H d N G g S E : ℝ} (hG : G ≠ 0)
    (hg : g ≠ 0) (hN : N ≠ 0) :
    S/g*H*(H*g/G)*(d*G/N)*E^2=S*H^2*d*E*(E/N) := by
  field_simp

theorem ms_height {S g : ℝ} (hg : 0 < g) (hs : g ≤ 2*S) :
    1+S/g ≤ 3*S/g := by
  field_simp
  linarith

theorem ms_budget {q j w E : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hw : 0 ≤ w) (hw' : w ≤ 0.0001) (he : E ≤ 10.39) :
    let m := w + 3*j + 41.7
    m < q ∧ q-j-m+23.4+E-3*j < 0.10 ∧ q-j-m+65.1+E-m < 0.10 ∧
    q-j-m+j+E-3*j < -12 := by
  simp only [abs_le] at *
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

#print axioms ms_compat
#print axioms ms_same
#print axioms ms_lcm
#print axioms ms_lifts
#print axioms ms_product
#print axioms ms_height
#print axioms ms_budget
end B33
