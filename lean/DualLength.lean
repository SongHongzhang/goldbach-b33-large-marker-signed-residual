import Mathlib

namespace B33

theorem dl_norm (m u t n x b : ℂ) :
    let d := m+3*u+t-n
    m/2+u-n-d-b+x*(m+3*u-d-b)+(1/2+x)*t =
    n*x-m/2-2*u-t/2-(1+x)*b := by
  dsimp
  ring

theorem dl_gap (q p m r : ℚ) (hq : 84.9999 ≤ q) (hp : p ≤ 85.0001)
    (hm : 74.6997 ≤ m) (hr : r ≤ 10.41) :
    m+3*q+27-176-r-(q+p) ≥ 0.2894 := by linarith

theorem dl_small (a j e : ℝ) :
    (1+a+j-|a|-e)-(1+a) = j-|a|-e := by ring

theorem dl_pair (m u p t n : ℝ) :
    (m+3*u+t-n) - (m+3*p+t-n) = 3*(u-p) := by ring

theorem dl_angles (u p l r : ℝ) :
    (l-3*u)-(r-3*p)+3*(u-p) = l-r := by ring

theorem dl_power (m u t n : ℝ) :
    2*(-m/2-u-t/2) + (m+3*u+t-n) = u-n := by ring

end B33

#print axioms B33.dl_norm
#print axioms B33.dl_gap
#print axioms B33.dl_small
#print axioms B33.dl_pair
#print axioms B33.dl_angles
#print axioms B33.dl_power
