import Mathlib

namespace B33

theorem orient_average {a b x y h k : ℝ}
    (hs : a+b = 1+h) (hk : x+y = k) (hh : h ≤ 0.2028) (hu : k ≤ 0.49998) :
    min (2*a+y-1) (2*b+x-1) ≤ 0.45279 := by
  rcases le_total (2*a+y-1) (2*b+x-1) with he|he
  · rw [min_eq_left he]; linarith
  · rw [min_eq_right he]; linarith

theorem orient_budget {a y r h m k : ℝ}
    (hh : h = a+y+r-1)
    (hm : m = a-r) (hu : k ≤ 0.49998) (ho : 2*a+y-1 ≤ 0.45279) :
    k+r-h+y/2+(m+h)/2-1+max 0 (m+h-k)/2+max 0 (1/2-k)/2 ≤ -0.00001 := by
  rw [max_eq_right (by linarith : (0:ℝ) ≤ 1/2-k)]
  rcases le_total 0 (m+h-k) with he|he
  · rw [max_eq_right he]; linarith
  · rw [max_eq_left he]; linarith

theorem orient_barrier {a y r h m k : ℝ}
    (hh : h = a+y+r-1)
    (hm : m = a-r) :
    k+r-h+y/2+(m+h)/2-1 = k-1/2 := by linarith

theorem orient_small {g x y : ℕ} (hg : g ≤ 1) (hc : g = 0 ∨ x = 0)
    (hk : g+2*x+3*y ≤ 5) : 7810*g+14035*x+20285*y ≤ 34320 := by
  have : y ≤ 1 := by omega
  interval_cases y <;> omega

theorem orient_small_sum {s t d : ℝ} (hs : s ≤ 0.34320)
    (ht : t < 0.0154) (hd : d ≤ 0.125) :
    s+t+d < 0.4836 := by linarith

theorem orient_extra {w z a t d : ℝ} (hz : z ≤ w) (hs : w+z ≤ 0.5708)
    (ht : a+t < 0.07786) (hd : d ≤ 0.125) :
    z+a+t+d < 0.48826 := by linarith

theorem orient_six {g x y z : ℕ} (hg : g ≤ 1) (hc : g = 0 ∨ x = 0)
    (hk : g+2*x+3*y+4*z = 6) :
    g = 0 ∧ ((x = 1 ∧ y = 0 ∧ z = 1) ∨
      (x = 3 ∧ y = 0 ∧ z = 0) ∨ (x = 0 ∧ y = 2 ∧ z = 0)) := by
  have : y ≤ 2 := by omega
  interval_cases y <;> interval_cases g <;> omega

theorem orient_window {k v t s : ℝ} (hk : k ≤ 0.49998)
    (hl : 0.49990+v/2+t < k) (hf : 0.49988+v/2+t+s < k) :
    v/2+t < 0.00008 ∧ v/2+t+s < 0.00010 := by
  constructor <;> linarith

theorem orient_many {g k u d t : ℝ} (hg : g ≤ 1) (hk : 7 ≤ k)
    (hu : 0.062475*(k-g)+0.0468*g ≤ u)
    (hd : 0.0942 < d) (ht : 0 ≤ t) : 0.51585 < u+d+t := by
  linarith

theorem orient_double {p q i j h v z w a : ℝ}
    (hs : p+q ≤ 1.0778) (hi : i ≤ 0.0625) (hj : j ≤ 0.0625)
    (hh : h = p+q+i+j-1) (hv : p+i-q-j ≤ v) (hv' : 0 ≤ v) (hp : z+w+a ≤ p)
    (hz : 0.24995+v/4 < z) (hw : 0.24995+v/4 < w)
    (ha : 0.24988+v/4-h < a) : False := by linarith

end B33

#print axioms B33.orient_average
#print axioms B33.orient_budget
#print axioms B33.orient_barrier
#print axioms B33.orient_small
#print axioms B33.orient_small_sum
#print axioms B33.orient_extra
#print axioms B33.orient_six
#print axioms B33.orient_window
#print axioms B33.orient_many
#print axioms B33.orient_double
