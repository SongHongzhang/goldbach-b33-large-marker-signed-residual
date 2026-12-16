import Mathlib

namespace B33

theorem sc_double {R : Type*} [CommRing R] (x a b : R) :
    x*(x+a+b)-(x+a)*(x+b) = -a*b := by ring

theorem sc_triple {R : Type*} [CommRing R] (x a b c : R) :
    (x+a)*(x+b)*(x+c)*(x+a+b+c)-x*(x+a+b)*(x+a+c)*(x+b+c) =
      a*b*c*(2*x+a+b+c) := by ring

theorem sc_reduce (x a b c m : ℤ) :
    m^4 ∣ (m*a)*(m*b)*(m*c)*(2*x+m*a+m*b+m*c)-m^3*(2*a*b*c*x) :=
  ⟨a*b*c*(a+b+c), by ring⟩

theorem sc_fourth {v : ℕ} (h : 13 ≤ v) :
    let b := (v+3)/4
    v ≤ 4*b ∧ 13*b ≤ 4*v ∧ v-3*b ≤ b := by
  dsimp
  omega

theorem sc_residue (v : ℕ) : v-3*((v+3)/4) ≤ (v+3)/4 := by omega

theorem sc_deep {a m d f t : ℝ} (ha : a ≤ 12*12*t) (ht : t ≤ 1/100000)
    (hm : m ≤ 4/13*(f-a)+a) (hf : f ≤ 6/7) (hf' : 4/5 < f)
    (hd : f-3*m ≤ d) : m < 13/48-4*t ∧ 1/200 < d := by
  constructor <;> linarith

theorem sc_room {u v t : ℝ} (hu : u ≤ 13/48-4*t)
    (hv : 13/48-t ≤ v) (ht : 0 < t) : u + 2*t < v := by linarith

theorem sc_cube {x y : ℤ} (m : ℤ) (h : m ∣ x-y) : m ∣ x^3-y^3 := by
  convert dvd_mul_of_dvd_left h (x^2+x*y+y^2) using 1
  ring

theorem sc_gcd {a b c d : ℕ} :
    GCDMonoid.gcd d (a*b*c) ∣ GCDMonoid.gcd d (a*b) * GCDMonoid.gcd d c :=
  gcd_mul_dvd_mul_gcd _ _ _

end B33
#print axioms B33.sc_double
#print axioms B33.sc_triple
#print axioms B33.sc_reduce
#print axioms B33.sc_fourth
#print axioms B33.sc_residue
#print axioms B33.sc_deep
#print axioms B33.sc_room
#print axioms B33.sc_cube
#print axioms B33.sc_gcd
