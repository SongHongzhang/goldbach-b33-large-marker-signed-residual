import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem browlift_weight (r x y : ℝ) (hr : 0 < r) (hx : r/2 ≤ x)
    (hy : 0 < y) : r^2*y ≤ 4*x^2*y := by
  apply mul_le_mul_of_nonneg_right _ hy.le
  nlinarith

theorem browlift_zero (t a b : ℝ) (ha : a=t) (hb : b=t) :
    2*t-a-b=0 := by linarith

theorem browlift_center (r s q j : ℤ) (hq : 0 < q) (hr : 2*|r| < q)
    (hs : 2*|s| ≤ q) (he : r=s+j*q) : r=s := by
  have h := abs_sub r s
  rw [show r-s=j*q by linarith,abs_mul,abs_of_pos hq] at h
  by_contra hn
  have hj : 1 ≤ |j| := Int.add_one_le_of_lt (abs_pos.mpr (show j ≠ 0 by
    intro hz
    rw [hz,zero_mul,add_zero] at he
    exact hn he))
  nlinarith

theorem browlift_carry (a d h l r s z m n : ℤ)
    (e : a-d*h*r=z*m) (f : a-d*l*s=z*n) :
    d*(h*r-l*s)=z*(n-m) := by
  rw [show z*(n-m)=z*n-z*m by ring, ← e, ← f]
  ring

theorem browlift_div (h l r s z c : ℤ) (he : h*r-l*s=z*c) :
    l ∣ h*r-z*c := by
  exact ⟨s, by linarith⟩

end B33

#print axioms B33.browlift_weight
#print axioms B33.browlift_zero
#print axioms B33.browlift_center
#print axioms B33.browlift_carry
#print axioms B33.browlift_div
