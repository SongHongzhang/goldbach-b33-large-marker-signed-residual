import Mathlib

namespace B33
open Finset

theorem rb2_scale {P W A B g N : ℝ} (hp : 0 < P) (hw : 0 < W)
    (ha : 0 < A) (hb : 0 < B) (hg : 0 < g) (hn : 0 < N) :
    (P*A*W*B/(N/g))/(A*B) = g*(P*W/N) := by field_simp

theorem rb2_gap {L p q g t : ℝ} (hp : p ≤ L/2-0.9*t) (hq : q ≤ L/2-0.9*t)
    (hg : g ≤ 0.1*t) :
    (p+q+g-L)/2 + g ≤ -0.75*t := by linarith

theorem rb2_budget {x y u v β : ℝ} (hx : x ≤ 0.5625) (hy : y ≤ 0.5625)
    (hu : u ≤ 0.125) (hv : v ≤ 0.0625) (hb : 0 ≤ β) (ht : β ≤ 1) :
    2*(x+y-1)-y+v ≤ -0.25 ∧
    (max x y+y)/2 + 1.5*u - 1 + 7*β/128 + max 0 (β/2-2*u)/4 +
      7*(1-β)/64 ≤ -0.1328125 := by
  constructor
  · linarith
  rcases max_choice (0 : ℝ) (β/2-2*u) with h | h <;> rw [h] <;> linarith [max_le hx hy]

theorem rb2_decay {K H : ℝ} (hk : 0 < K) (hh : 0 < H) :
    K/(1+K/H)^2 ≤ H^2/K := by
  field_simp
  nlinarith

theorem rb2_sum (m : ℕ) : (∑ i ∈ range m, (1/2:ℝ)^i) ≤ 2 := by
  have h := geom_sum_mul (1/2:ℝ) m
  linarith [show (0:ℝ) ≤ (1/2:ℝ)^m by positivity]

theorem rb2_tail {g z m : ℕ} (h : g ∣ m) (h' : g ∣ z) :
    g ∣ Nat.gcd m z := Nat.dvd_gcd h h'

theorem rb2_cut {m b p : ℕ} (hp : 0 < p) :
    b < m / p ↔ (b+1)*p ≤ m := Nat.le_div_iff_mul_le hp

theorem rb2_bound {n J k m : ℝ} (hJ : 0 < J)
    (hm : 0 < m) (h : m*J ≤ n+k*m) (hk : k ≤ J/2) :
    m ≤ 2*n/J := by
  rw [le_div_iff₀ hJ]
  nlinarith

end B33
#print axioms B33.rb2_scale
#print axioms B33.rb2_gap
#print axioms B33.rb2_budget
#print axioms B33.rb2_decay
#print axioms B33.rb2_sum
#print axioms B33.rb2_tail
#print axioms B33.rb2_cut
#print axioms B33.rb2_bound
