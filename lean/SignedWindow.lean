import Mathlib

namespace B33

theorem bctw_left {K : Type} [Field K] (b d j h r : K)
    (hd : d ≠ 0) (hj : j ≠ 0) (hh : h ≠ 0) (hr : r = h*d*j) :
    b/(j^3*h) = b*d/(j^2*r) := by rw [hr]; field_simp

theorem bctw_right {K : Type} [Field K] (b d q k r : K)
    (hd : d ≠ 0) (hq : q ≠ 0) (hk : k ≠ 0) (hr : r = -k*d*q) :
    -b/(q^3*k) = b*d/(q^2*r) := by rw [hr]; field_simp

theorem bctw_shift (h d j a k q : ℤ) :
    h*d*j-(a*j+k*d)*q = (h*j-k*q)*d-a*j*q := by ring

theorem bctw_factor (p v x y : ℂ) :
    (p*x-1)*(v*y-1) = 1 - v*y + p*x*(v*y-1) := by ring

theorem bctw_color (z w : ℂ) : 4 * (z/4+w/4) = z+w := by ring

theorem bctw_cost :
    (21 - 25.25 : ℚ) ≤ -1.25 ∧ (25.25 - 26.5 : ℚ) = -1.25 ∧
    (85+11+50.5-112 : ℚ) = 34.5 ∧
    (50.5+34.5 : ℚ) = 85 ∧
    (11+(85-112)/2-1.25/2 : ℚ) < -3.1 ∧
    (11*1.5 : ℚ) > 3.1 := by norm_num

end B33

#print axioms B33.bctw_left
#print axioms B33.bctw_right
#print axioms B33.bctw_shift
#print axioms B33.bctw_factor
#print axioms B33.bctw_color
#print axioms B33.bctw_cost
