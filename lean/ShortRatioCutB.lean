import Mathlib

namespace B33

theorem bshframe_cancel (a b c d n r t u : ℤ)
    (h : a*b=n) (g : c*d=t) (e : n*u=t*r) :
    a*b*u=c*d*r := by rw [h,g,e]

theorem bshframe_paths {F : Type*} [Field F] (x y z u a b c d : F)
    (hx : x ≠ 0) (ha : y = a*x) (hb : z = b*y)
    (hc : u = c*x) (hd : z = d*u) :
    a*b=c*d := by
  apply mul_right_cancel₀ hx
  calc
    a*b*x = b*(a*x) := by ring
    _ = z := by rw [← ha, ← hb]
    _ = d*(c*x) := by rw [← hc, ← hd]
    _ = c*d*x := by ring

theorem bshframe_lift (q a b : ℤ) (h : q ∣ a-b) (hl : |a-b| < q) : a=b := by
  by_contra hn
  have hne := sub_ne_zero.mpr hn
  have hd : q ∣ |a-b| := by
    rcases le_total 0 (a-b) with h₀ | h₀
    · rwa [abs_of_nonneg h₀]
    · rw [abs_of_nonpos h₀]
      exact dvd_neg.mpr h
  have h1 := Int.le_of_dvd (abs_pos.mpr hne) hd
  exact (not_lt_of_ge h1) hl

theorem bshframe_norm (q h k l t b : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (ht : 0 < t)
    (hb : 0 < b) :
    (h^2*k^2*l^4/(q*t^2))*(h^2*k^4*l^3/q)/
      ((h*l^2)*(h*k^3*l^2/(q*b)))^2 = b^2/(l*t^2) := by field_simp

theorem bshframe_budget (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let r := x+3*y-2*a-c-g-z
    p-r/2-241/10 < -7/100 ∧ p-l/2-216/10 < -7/100 ∧ 4*(k-188/10) < x-1/10 ∧
    6*(k-259/10) < x-3/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bshframe_cancel
#print axioms B33.bshframe_paths
#print axioms B33.bshframe_lift
#print axioms B33.bshframe_norm
#print axioms B33.bshframe_budget
