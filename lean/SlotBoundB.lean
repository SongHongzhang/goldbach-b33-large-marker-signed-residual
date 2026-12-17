import Mathlib

namespace B33

theorem bslotbound_factor (r x y u v : ℝ) :
    x-y+2*r*((x+u)-(y+v)) = ((1+2*r)*x+2*r*u)-((1+2*r)*y+2*r*v) := by ring

theorem bslotbound_old {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (m : ℕ) (h : s.card ≤ m) (g : t.card ≤ m) :
    (s ×ˢ t).card ≤ m^2 := by
  rw [Finset.card_product, sq]
  exact Nat.mul_le_mul h g

theorem bslotbound_step (F : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (h : ∀ n, F (n+1) ≤ c*F n) (a : F 0 ≤ 1) :
    ∀ n, F n ≤ c^n := by
  intro n
  induction n with
  | zero => simpa using a
  | succ n ih =>
    rw [pow_succ']
    exact (h n).trans (mul_le_mul_of_nonneg_left ih hc)

theorem bslotbound_dyad (x y z C : ℝ) (h : x ≤ C*(y+z))
    (a : y ≤ C*z) (hc : 0 ≤ C) :
    x ≤ C*(C+1)*z := by nlinarith

theorem bslotbound_window (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    k+4*l+(2*d+2*k-x)-d-2*u < -31.9 ∧
    26.8+k+4*l+(2*d+2*k-x)-d-2*u < -5.1 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bslotbound_factor
#print axioms B33.bslotbound_old
#print axioms B33.bslotbound_step
#print axioms B33.bslotbound_dyad
#print axioms B33.bslotbound_window
