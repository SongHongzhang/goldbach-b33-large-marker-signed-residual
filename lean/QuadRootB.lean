import Mathlib

namespace B33

theorem bquadro_gauss (a b x d : ℤ) :
    a*((x+d)^2-x^2)+b*d=2*a*d*x+(a*d^2+b*d) := by ring

theorem bquadro_gap (p i u v : ℤ) (h : u < p) (g : 0 ≤ v) :
    i*p+u < (i+1)*p+v := by linarith

theorem bquadro_carry (p i j u v r t : ℤ) (hp : 0 < p)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u < p) (hw : v < p)
    (hr : 0 ≤ r) (ht : r < p) (h : (i-j)*p+(u-v)=t*p+r) :
    i-j=t ∨ i-j=t+1 := by
  have a : -p < (i-j-t)*p := by nlinarith
  have b : (i-j-t)*p < 2*p := by nlinarith
  by_contra! hn
  rcases lt_or_gt_of_ne hn.1 with e|e
  · nlinarith [show i-j-t ≤ -1 by omega]
  · nlinarith [show 2 ≤ i-j-t by omega]

theorem bquadro_unique {F : Type*} [Field F] (x y z : F) (hx : x ≠ 0)
    (h : x*y=x*z) : y=z := mul_left_cancel₀ hx h

end B33

#print axioms B33.bquadro_gauss
#print axioms B33.bquadro_gap
#print axioms B33.bquadro_carry
#print axioms B33.bquadro_unique
