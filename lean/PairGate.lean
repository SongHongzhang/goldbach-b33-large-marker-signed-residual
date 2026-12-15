import Mathlib

namespace B33

theorem pg_exclude {l r a s : ℝ}
    (ha : r-l ≤ a) (hs : l < s) (hr : s+a < r) : False := by linarith

theorem pg_spread {l u r a b : ℝ}
    (hu : 2*(r-l) < u) (hs : l < a+b) (hw : u-l ≤ b-a) :
    r-l < b := by linarith

theorem pg_bounds {g d e m j : ℝ} (hg : 0 ≤ g) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hm : m ≤ d+e) (hj : j = g+d) :
    let l := 0.1381+d+e+j/3
    let r := 0.21055-g-d-e
    2*(r-l) < 0.14805-g-m ∧
    0.2006+m+j/3 < 3*l-r ∧
    2*(r-l)-l = 0.0068-3*g-6*d-5*e := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem pg_open {l u v r a b : ℝ}
    (hu : l < u) (hv : v < 3*l-r) (hp : l < a+b) (hab : a ≤ b)
    (hb : b < r-l) :
    ∃ m : ℝ, l < m ∧ m ≤ u ∧
      ∀ x : ℝ, l < x → x < m → v < x+a ∧ x+a < r ∧ v < x+b ∧ x+b < r := by
  refine ⟨min u (r-b), lt_min hu (by linarith), min_le_left _ _, ?_⟩
  intro x hx hy
  have h := lt_of_lt_of_le hy (min_le_right u (r-b))
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem pg_long {x y z t : ℝ} (hx : 0.1381 < x) (hy : 0.1381 < y)
    (hx' : x < 0.14805) (hy' : y < 0.14805)
    (hz : 0.56955 < z) (ht : t < 0.26559) :
    t < x+y ∧ t < z-x-y := by constructor <;> linarith

theorem pg_strip {a b l r v : ℝ} (hs : l+v < a+b)
    (ha : a ≤ b) (hb : b < r-l) : v < 2*(r-l)-l := by linarith

theorem pg_endpoint {b c e h : ℝ} (hh : e ≤ h)
    (hchange : b < c ∧ c-2*e ≤ b) : c-2*h ≤ b ∧ b < c := by
  exact ⟨by linarith [hchange.2], hchange.1⟩

theorem pg_sample :
    let g := (1.0855 : ℝ)-0.574-0.510
    let d : ℝ := 0.001
    let j := g+d
    let l := 0.1381+d+j/3
    l+0.000004 < 0.065+0.078 ∧ 0.065+0.078 < 0.14805-g-d ∧
    0.21055-g-d-l < 0.078 ∧ 0.078 < 0.08555-g ∧
    0.2631+j/3 < 0.280 ∧ 0.2631+j/3 < 0.510-0.143 := by
  norm_num

end B33
#print axioms B33.pg_exclude
#print axioms B33.pg_spread
#print axioms B33.pg_bounds
#print axioms B33.pg_open
#print axioms B33.pg_long
#print axioms B33.pg_strip
#print axioms B33.pg_endpoint
#print axioms B33.pg_sample
