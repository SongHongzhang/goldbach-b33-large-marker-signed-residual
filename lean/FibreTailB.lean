import Mathlib

namespace B33

theorem bfibtl_shift (u v h w : ℤ) :
    (u*h)^2*w - h^2*(u^2*w) = 0 ∧ (v*h)^2 = v^2*h^2 := by
  constructor <;> ring

theorem bfibtl_tail (r m : ℝ) (hr : 0 ≤ r) (hm : 2*|m| ≤ r) :
    r^2 ≤ 4 * (r-m)^2 := by
  have h : r ≤ 2*(r-m) := by linarith [le_abs_self m]
  nlinarith

theorem bfibtl_gram (x y e a : ℝ) (h : y^2 ≤ a + y*e) :
    y^2 ≤ 2*a + e^2 ∧ x*y ≤ x^2/2 + a + e^2/2 := by
  constructor <;> nlinarith [sq_nonneg (y-e),sq_nonneg (x-y)]

theorem bfibtl_trunc (u a b c : ℝ) (h : u ≤ a + b) (k : u ≤ c) (ha : 0 ≤ a) :
    u ≤ a + min b c := by
  rcases le_total b c with hbc | hbc
  · rwa [min_eq_left hbc]
  · rw [min_eq_right hbc]
    linarith

theorem bfibtl_cut (t f : ℝ) : t/12 - max t f ≤ -11*f/12 := by
  linarith [le_max_left t f,le_max_right t f]

theorem bfibtl_powers (s x y z a c g t : ℝ)
    (hx : x ≤ 8500001/100000) (hy : y ≤ 11) (hz : 1119999/10000 ≤ z)
    (hl : 8499999/100000 ≤ x) (hly : 1099999/100000 ≤ y)
    (hs : s ≤ 5601/100) (ht : 7 ≤ t) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let r := d+k-x
    let f := k-(x-d)/2
    r < 601/100 ∧ 2*k < x-4 ∧ 2*d > x ∧
    f < 2301/100 ∧ g-97/100-11*t/12 < -2 ∧
    -(198:ℝ)/100+f/12 < -3/50 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bfibtl_shift
#print axioms B33.bfibtl_tail
#print axioms B33.bfibtl_gram
#print axioms B33.bfibtl_trunc
#print axioms B33.bfibtl_cut
#print axioms B33.bfibtl_powers
