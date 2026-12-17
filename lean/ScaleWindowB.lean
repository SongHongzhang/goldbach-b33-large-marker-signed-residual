import Mathlib

namespace B33

theorem bscali_diff (v i r u t : ℚ) (hu : u ≠ 0) (hi : i ≠ 0) (ht : t ≠ 0) :
    v/u-r/i=((v*i-r*u)/t)/(u*i/t) := by field_simp

theorem bscali_cost (h l t q k : ℝ) (hl : 0 < l) (ht : 0 < t) (hh : 0 < h) :
    t^2*(h*l^2/t)*(q*l^2/t*k^2)/(h*l^2*k^2)^2=q/(h*k^2) := by
  field_simp

theorem bscali_weil (a b : ℝ) : 2*a*b ≤ a^2+b^2 := by
  nlinarith [sq_nonneg (a-b)]

theorem bscali_power (s x y z a c g : ℝ) :
    let p := 2*s-x-8*a-6*c-2*g
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    p-2*l-g = 2*s-x-2*y-6*a-4*c-g ∧
    p+(x-h)/2-k = 3*s/2-2*x-2*y+z-7*a-11*c/2-3*g/2 ∧
    s-(x+y)/2-3*(a+c)/2+(x/2+y-a-s-g)/2 = p/4 := by
  dsimp
  constructor
  · ring
  constructor <;> ring

theorem bscali_window (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : 1119999/10000 ≤ z) (hZ : z ≤ 1120001/10000)
    (hY : y ≤ 11) (hX : x ≤ 8500001/100000)
    (hs : 533/10 ≤ s) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hl : 0 ≤ y-a-c-g) :
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    let d := 2*s-x-2*y-6*a-4*c-g
    let e := 3*s/2-2*x-2*y+z-7*a-11*c/2-3*g/2
    2*k < x-4 ∧ h+2*l < x-9 ∧ g+28 < h ∧
    (51/10 ≤ 6*a+4*c+g → d < -7/100 ∧ e < -19/10) ∧
    (6*a+4*c+g < 51/10 → 58/10 < l ∧ g < 53/10) := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · intro h
    constructor <;> linarith
  · intro h
    constructor <;> linarith

end B33

#print axioms B33.bscali_diff
#print axioms B33.bscali_cost
#print axioms B33.bscali_weil
#print axioms B33.bscali_power
#print axioms B33.bscali_window
