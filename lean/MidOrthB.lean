import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bmidorth_zero (q e r : ℝ) (h : q*r=1) :
    ((q-1)*(q*e-1) - (1-(q*e-1)))*r = q*e-1-r := by
  have h' := congrArg (fun x : ℝ => (q*e-1)*x) h
  linarith

theorem bmidorth_path (p a x y d q c : ℝ)
    (hx : x=q*d-c) :
    p^2-y = p*(p-a*x)+a*q*d*p-a*c*p-y := by rw [hx]; ring

theorem bmidorth_absorb (t m u : ℝ)
    (h : 2*t^2 ≤ 4*u*t+m) : t^2 ≤ m+4*u^2 := by
  nlinarith [sq_nonneg (t-2*u)]

theorem bmidorth_squeeze (l c n q : ℝ)
    (h₁ : |l-c| ≤ q) (h₂ : |n-2*c| ≤ 3*q) :
    |n-2*l| ≤ 5*q := by
  rw [abs_le] at *
  constructor <;> linarith

theorem bmidorth_window (x y s z k : ℝ)
    (_hx : x ≤ 85.00001) (_hy : y ≤ 11) (_hs : s ≤ 56.01)
    (_hz : 111.9999 ≤ z) (_hk : k=s+x+y-z) :
    2*k-x < -4.97 := by linarith

end B33

#print axioms B33.bmidorth_zero
#print axioms B33.bmidorth_path
#print axioms B33.bmidorth_absorb
#print axioms B33.bmidorth_squeeze
#print axioms B33.bmidorth_window
