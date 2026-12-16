import Mathlib

namespace B33

theorem bshfz_span (n a d k : ℕ) (ha : 0 < a)
    (hk : a + d*k ≤ n) : d*k < n := by omega

theorem bshfz_inject (a b d : ℕ)
    (h : a % d = b % d) (hl : a < b + d) (hr : b < a + d) : a = b := by
  have ha := Nat.mod_add_div a d
  have hb := Nat.mod_add_div b d
  rw [h] at ha
  rcases lt_trichotomy (a / d) (b / d) with h'|h'|h'
  · have hh := Nat.mul_le_mul_left d (Nat.succ_le_of_lt h')
    rw [Nat.mul_succ] at hh
    omega
  · rw [h'] at ha
    omega
  · have hh := Nat.mul_le_mul_left d (Nat.succ_le_of_lt h')
    rw [Nat.mul_succ] at hh
    omega

theorem bshfz_len (s k : ℝ) (h : 55.99 ≤ s) (g : s ≤ 56)
    (hk : 5 ≤ k) (hg : k < 8.5) :
    89.5 ≤ 107-(4*s-149)/2+4*k ∧ 107-(4*s-149)/2+4*k < 103.53 := by
  constructor <;> linarith

theorem bshfz_sides (p k : ℝ) :
    let z := 107-p/2+4*k;
    -4*k+(z-85)-22 = -p/2 ∧ -4*k+(z-22)-85 = -p/2 := by
  dsimp
  constructor <;> ring

theorem bshfz_cut (p : ℝ) (h : 74.96 ≤ p) :
    -p/2 < -22 ∧ -p/8 < -8.5 := by constructor <;> linarith

end B33

#print axioms B33.bshfz_span
#print axioms B33.bshfz_inject
#print axioms B33.bshfz_len
#print axioms B33.bshfz_sides
#print axioms B33.bshfz_cut
