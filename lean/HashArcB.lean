import Mathlib

namespace B33

theorem bhasharc_divisor (M w v r s n : ℤ)
    (h : n ∣ M*w-r) (g : n ∣ M*v-s) :
    n ∣ M*(w-v)-(r-s) := by
  convert dvd_sub h g using 1
  ring

theorem bhasharc_nonzero (M w v a : ℤ) (h : |a| < M) (hne : w ≠ v) :
    M*(w-v)-a ≠ 0 := by
  obtain ⟨hl,hr⟩ := abs_lt.mp h
  rcases lt_or_gt_of_ne hne with hw | hw
  · nlinarith
  · nlinarith

theorem bhasharc_bin (r s j n m : ℤ) (h : n*j ≤ m*r) (i : m*r < n*(j+1))
    (k : n*j ≤ m*s) (l : m*s < n*(j+1)) :
    |m*(r-s)| < n := by
  rw [abs_lt]
  constructor <;> linarith

theorem bhasharc_cost (A D c L : ℝ) (hd : 0 < D) (hc : 0 < c) (hl : 0 ≤ L)
    (h : A ≤ 6*D) :
    c*A*(1+L/(c*D)) ≤ c*A+6*L := by
  field_simp
  nlinarith

theorem bhasharc_osc (x y u v : ℝ) (a : |x| < u) (b : |y| < v) :
    |x-y| < u+v := by
  rw [abs_lt] at *
  constructor <;> linarith

end B33

#print axioms B33.bhasharc_divisor
#print axioms B33.bhasharc_nonzero
#print axioms B33.bhasharc_bin
#print axioms B33.bhasharc_cost
#print axioms B33.bhasharc_osc
