import Mathlib

namespace B33

theorem bddvavg_div (q a b m : ℕ) (h : q*Nat.lcm a b ∣ m) :
    q ∣ m ∧ a ∣ m ∧ b ∣ m := by
  have hh : Nat.lcm a b ∣ m := dvd_trans (dvd_mul_left _ _) h
  exact ⟨dvd_trans (dvd_mul_right _ _) h, dvd_trans (Nat.dvd_lcm_left a b) hh,
    dvd_trans (Nat.dvd_lcm_right a b) hh⟩

theorem bddvavg_norm (r q l w : ℝ) (hr : r ≠ 0) (hq : q ≠ 0)
    (hl : l ≠ 0) (hw : w ≠ 0) :
    (q*r)*(q*l^2*w+w^2)/(q*l^2*r*w^2)=q/w+1/l^2 := by
  field_simp

theorem bddvavg_mix (d x y : ℝ) :
    (d^2)^4*d^10*(x^3)^3*y^9 = d^18*(x*y)^9 := by ring

theorem bddvavg_weight (e j d x y : ℝ) (he : 0 < e) :
    (e*j)^4*e^10*(d*x)^3*y/e^18=(d*j*x/e)^3*(j*y/e) := by
  field_simp

theorem bddvavg_budget (u : ℝ) (_hlow : 114/10 ≤ u) (_hup : u ≤ 127/10)
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let f := x-2*d-k+u
    let w := x-5*d/2
    let cost := fun v : ℝ => p-u+(v-2*l)/6
    d+k-u < x-5 ∧ x-3*k+2*l < -4 ∧ p-u-2*l < -6 ∧
    cost f-l < -5 ∧ cost w-l < -5 ∧
    cost f+(f-k+u-2*l)/18 < -4/100 ∧ cost w+(w-k+u-2*l)/18 < -4/100 ∧
    cost f+(f-k+u+x-9*u)/18 < -4/100 ∧
    cost w+(w-k+u+x-9*u)/18 < -4/100 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bddvavg_div
#print axioms B33.bddvavg_norm
#print axioms B33.bddvavg_mix
#print axioms B33.bddvavg_weight
#print axioms B33.bddvavg_budget
