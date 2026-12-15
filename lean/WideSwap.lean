import Mathlib

namespace B33

theorem ws_small {s r m q d i t : ℝ} (hs : s < 0.0856)
    (hr : r < 0.0231) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (hm : m+q ≤ 1.0855) (ht : 0.24995 ≤ t)
    (h : s+r+d+i < m+q+d+i-1+0.00005 ∨ t < s+r+d+i) :
    s+r < 0.08555 := by
  rcases h with h|h <;> linarith

theorem ws_first {m q r d i : ℝ} (hr : r < 0.08555) (hd : d ≤ 0.0625)
    (hi : i ≤ 0.0625) (hm : 0.00005 ≤ m-q+d) :
    r+d+i < 0.21055 ∧ q+i-(m-r)+0.00005 ≤ r+d+i := by
  constructor <;> linarith

theorem ws_cap {m q d i t : ℝ} (ha : m-q+d < 0.00005)
    (hi : t-0.21055 < i)
    (ht : t = min 0.2631 (0.24995+|m+d-q-i|/4)) :
    0.263066 < t := by
  have h := neg_le_abs (m+d-q-i)
  rcases le_total 0.2631 (0.24995+|m+d-q-i|/4) with h1|h1
  · rw [min_eq_left h1] at ht
    linarith
  · rw [min_eq_right h1] at ht
    linarith

theorem ws_second {m q d i t x r e : ℝ} (hm : 0.507 < m)
    (hq : q < 0.5785) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (ht : 0.263066 < t) (hx : t < x+d+i) (he : 0 ≤ e) :
    q+i-(m-r)+0.00406 < r+x+e := by linarith

theorem ws_bounds {a b u : ℝ} (ha : a ≤ 0.641) (hb : b ≤ 0.641)
    (hu : u < 0.21055) (h : a+b-1+0.00005 ≤ u) :
    2*(a+b-1)-min a b < -0.1485 ∧
    (a+b)/2+u-0.8203125 < -0.0045125 := by
  rcases le_total a b with h1|h1
  · rw [min_eq_left h1]
    constructor <;> linarith
  · rw [min_eq_right h1]
    constructor <;> linarith

theorem ws_two {s g t q : ℝ} (hs : s < 0.08555) (ht : 0.263066 < t)
    (hg : g+2*t < q) (hq : q < 0.5785) :
    s+g < t-0.125 := by linarith

theorem ws_none {y z g : ℝ} (hy : y < 0.21055) (hz : z < 0.21055)
    (hg : g < 0.08555) : y+z+g < 0.507 := by linarith

theorem ws_one {r y d i : ℝ} (hr : r < 0.14805)
    (hy : y < 0.21055) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) :
    r+y+d+i < 0.4836 := by linarith

end B33

#print axioms B33.ws_small
#print axioms B33.ws_first
#print axioms B33.ws_cap
#print axioms B33.ws_second
#print axioms B33.ws_bounds
#print axioms B33.ws_two
#print axioms B33.ws_none
#print axioms B33.ws_one
