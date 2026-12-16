import Mathlib

namespace B33

theorem tk_square {R : Type*} [CommRing R] (x y w : R) :
    (1+y^2)*(1+x^2+(x*y-w)^2) =
    (1+y^2+w^2)+((1+y^2)*x-y*w)^2 := by ring

theorem tk_subst {x y w d : ℝ} (hd : 0 < d) (hd2 : d^2=1+y^2+w^2) :
    (1+x^2+(x*y-w)^2)/(1+y^2+w^2)=
    (1+(((1+y^2)*x-y*w)/d)^2)/(1+y^2) := by
  rw [← hd2]
  field_simp
  nlinarith [tk_square x y w]

theorem tk_twist {a b u v p q : ℝ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hu : u ≠ 0) (hv : v ≠ 0) (hp : p ≠ 0) (hq : q ≠ 0) :
    ((b^2/v*p/q^2)/(a^2/u*q/p^2))/(u/v)=(b/a)^2*(p/q)^3 := by
  field_simp

theorem tk_linear {d w : ℝ} (hd : d^2=1+w^2) (t z a b X Y : ℝ) :
    (t*(d*X+w*Y)+z*Y)*d^2 + b*((d*X+w*Y)*w+Y) + a*(d*X+w*Y-Y*w)
    = (t*d^2+b*w+a)*d*X+(t*w+z+b)*d^2*Y := by
  linear_combination -b*Y*hd

theorem tk_diff {d w s t : ℝ} (hd : d^2=1+w^2) (hs : s^2=1) (ht : t^2=1)
    (u v a b : ℝ) :
    (s*u*w+t*v+b)^2*d^2-(s*u*d^2+b*w+a)^2 =
    (v^2-u^2-2*s*u*a+2*t*v*b+2*s*t*u*v*w)*d^2+
      b^2-a^2-2*a*b*w := by
  linear_combination -s^2*u^2*d^2*hd - u^2*d^2*hs + v^2*d^2*ht + b^2*hd

theorem tk_odd (a b c x : ℝ) :
    ((a+b*x+c*x^2)+(a+b*(-x)+c*(-x)^2))/2=a+c*x^2 := by ring

theorem tk_contrast (P Q R S : ℝ) :
    let f := fun s t : ℝ => P+Q*(s*R-t*S)
    f 1 (-1)-f (-1) 1=2*Q*(R+S) ∧
    f 1 1+f (-1) (-1)=f 1 (-1)+f (-1) 1 := by
  dsimp
  constructor <;> ring

#print axioms tk_square
#print axioms tk_subst
#print axioms tk_twist
#print axioms tk_linear
#print axioms tk_diff
#print axioms tk_odd
#print axioms tk_contrast
end B33
