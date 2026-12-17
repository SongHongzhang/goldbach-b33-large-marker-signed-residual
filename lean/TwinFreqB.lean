import Mathlib

namespace B33

theorem btwinfreq_cross {F : Type*} [Field F] (h j a b : F)
    (he : h^2*a = j^2*b) : j*b*j = h*a*h := by
  linear_combination -he

theorem btwinfreq_lock {F : Type*} [Field F] (h j a b u w : F)
    (hj : j ≠ 0) (he : h^2*a = j^2*b) (hd : h*w = j*u) :
    a*u^2 = b*w^2 := by
  apply mul_left_cancel₀ (pow_ne_zero 2 hj)
  calc
    j^2 * (a*u^2) = a*(j*u)^2 := by ring
    _ = a*(h*w)^2 := by rw [hd]
    _ = (h^2*a)*w^2 := by ring
    _ = j^2 * (b*w^2) := by rw [he]; ring

theorem btwinfreq_cost (h q a v : ℝ) (hh : 0 < h) (hq : 0 < q) (ha : 0 < a)
    (hv : 0 < v) :
    (a^2/q*(h/v)*(1+v^2/q))/(h^2*a^2/q) = 1/(h*v)+v/(h*q) := by
  field_simp

theorem btwinfreq_opt (m t : ℝ) (hm : 2 ≤ m)
    (ht : 4.5 ≤ t) (ht' : t ≤ 565/54) :
    (m ≤ 10 ∨ 11 ≤ m) →
    (82.5-t + min (m*t-85) 22)/m ≤ 55/6 := by
  intro h
  rw [div_le_iff₀ (by linarith : 0 < m)]
  rcases h with h|h
  · nlinarith [min_le_left (m*t-85) (22:ℝ)]
  · linarith [min_le_right (m*t-85) (22:ℝ)]

theorem btwinfreq_window
    (s x y z a c g t : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (_ht : 4.5 ≤ t) (_ht' : t ≤ 11.4) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let v := x+2*p-d-2*k
    let r := d/2+v-(d+2*l)/3+0.002
    d+2*l+2.6 < x ∧ k-t+4*l+5.2 < x ∧ d+(k-t)/2 < x ∧
    47.9 + 3*r < x ∧ 47.9 + 3*r < d+(x-k+t)/2 ∧
    r < 9.3 ∧ r+4.8 < 2*l ∧ 2*r+2.4 < 2*l ∧ 3*r+12 < 4*l ∧
    (10.5 ≤ t → d+k-t < x-4 ∧
     10*r < 2*d+2*k-2*t-x+(10*t-x) ∧ 10*r < 2*d+2*k-2*t-x+2*l ∧
     10*r < 5*d/2+k-t-x+(10*t-x) ∧ 10*r < 5*d/2+k-t-x+2*l) := by
  dsimp
  repeat' first | apply And.intro | intro hcut | linarith

end B33

#print axioms B33.btwinfreq_cross
#print axioms B33.btwinfreq_lock
#print axioms B33.btwinfreq_cost
#print axioms B33.btwinfreq_opt
#print axioms B33.btwinfreq_window
