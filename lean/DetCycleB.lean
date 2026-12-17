import Mathlib

namespace B33

theorem bdetcycle_num (u v i j : ℤ) : v*i-j*u = -(u*j-i*v) := by ring

theorem bdetcycle_gcd (h z d : ℕ) (hd : Nat.Coprime h d) :
    Nat.gcd h (d*z) = Nat.gcd h z := by
  rw [Nat.gcd_comm h (d*z), Nat.gcd_comm h z]
  exact hd.symm.gcd_mul_left_cancel z

theorem bdetcycle_weight (S A G : ℝ) (hs : 0 < S) :
    (A^2*G^2)^3 = (A^6/S)*(S*G^6) := by
  field_simp

theorem bdetcycle_mom (S : ℝ) (hs : 1 ≤ S) : S^12*S ≤ S^23 := by
  rw [← pow_succ]
  exact pow_le_pow_right₀ hs (by decide)

theorem bdetcycle_mix :
    (1/36:ℚ)+34/36+1/36=1 ∧ (1/36:ℚ)*24=2/3 ∧
    (-29.72-11.6:ℚ)/36 < -1.14 := by norm_num

theorem bdetcycle_range (x d k l t : ℝ) (hx : x ≤ 85.00001)
    (hd : 45.889 ≤ d) (hk : 37.299 ≤ k) (hl : 5.8 ≤ l)
    (ht : 4.5 ≤ t) (hu : t ≤ 11.4) :
    x-2*d-k+t < -29.72 ∧ x-5*d/2 < -29.72 ∧
    x-24*t < -11.6 ∧ -2*l ≤ -11.6 := by
  repeat' first | apply And.intro | linarith

theorem bdetcycle_budget
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let v := x+2*p-d-2*k
    45.889 ≤ d ∧ 37.299 ≤ k ∧ 5.8 ≤ l ∧
    d+3*(2*x+2*p-d-5*k+9) < -0.25 ∧
    d+3*(v-4*l+2*l/3) < -18 ∧
    d+3*(v-(d+2*l)/3-1.14) < -1.32 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bdetcycle_num
#print axioms B33.bdetcycle_gcd
#print axioms B33.bdetcycle_weight
#print axioms B33.bdetcycle_mom
#print axioms B33.bdetcycle_mix
#print axioms B33.bdetcycle_range
#print axioms B33.bdetcycle_budget
