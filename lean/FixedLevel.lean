import Mathlib

namespace B33
open Finset

theorem fl_split {a n v : ℕ} (hn : 0 < n) (h : a ∣ n*v) :
    a / a.gcd n ∣ v := by
  have hh : a.gcd n * (n * (a / a.gcd n)) = a.gcd n * a.lcm n := by
    rw [Nat.gcd_mul_lcm, mul_left_comm, Nat.mul_div_cancel' (Nat.gcd_dvd_left a n), mul_comm]
  have hl := Nat.mul_left_cancel (Nat.gcd_pos_of_pos_right a hn) hh
  have hd := Nat.lcm_dvd h (dvd_mul_right n v)
  rw [← hl] at hd
  exact (Nat.mul_dvd_mul_iff_left hn).mp hd

theorem fl_period {p q b₁ b₂ : ℕ} :
    b₁ / Nat.gcd b₁ b₂ ∣ q * (p * Nat.lcm b₁ b₂) := by
  exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right
    ((Nat.div_dvd_of_dvd (Nat.gcd_dvd_left ..)).trans (Nat.dvd_lcm_left ..)) _) _

theorem fl_scale {P W A U N d : ℝ} (hp : 0 < P) (hw : 0 < W) (ha : 0 < A)
    (hu : 0 < U) (hn : 0 < N) (hd : 0 < d) :
    let F := A^2 * U^2 / d
    let s := A * U^2 / d
    let H := A^2*P*W*U/N
    let M := W*s/P
    let R := H*U/d
    M^2/F = (W*U/P)^2/d ∧ R/F = H/(A^2*U) ∧
      M*R*N = (s*W)^2*A ∧ M/H = U*N/(A*P^2*d) := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

theorem fl_cost (a y u l : ℝ) :
    let h := a+y-1+l
    let G := h+l+u-(a+y-u)/2
    G + 7*(1+l)/128 + ((1+l)/2-2*u-2*l)/4 =
        (a+y)/2+u-0.8203125+1.6796875*l ∧
    G + (1/2-2*u-2*l)/2 + 7*l/64 + (l+y+u-a-h)/2 =
        u-0.25+(y-a)/2+1.109375*l := by
  dsimp
  constructor <;> ring

theorem fl_power {a y u l : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ a)
    (hu : 0.19065 ≤ u) (hv : u ≤ 0.21055) (ho : y-u ≤ 0.373375)
    (hl : l ≤ 0.0355) :
    let h := a+y+l-1
    let E := (a+y)/2+u-0.8203125+1.6796875*l
    h-u ≤ -0.01715 ∧ 2*h-y ≤ -0.207 ∧
      2*u+2*l ≤ 0.4921 ∧ 1+u-2*a ≥ 0.0427 ∧
      E+h-u ≤ -0.0032 ∧ E-h/2 ≤ -0.067 ∧ E-25*h/64 ≤ -0.047 ∧
      u-0.25+(y-a)/2+1.109375*l ≤ -0.000067 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem fl_slots {a v : ℝ} {k : ℕ} (ha : 0.56955 < a) (hv : 0.05255 < v)
    (h : a + v + k*0.0355 ≤ 1) : k ≤ 10 := by
  by_contra! hn
  have : (11 : ℝ) ≤ k := by exact_mod_cast hn
  linarith

end B33

#print axioms B33.fl_split
#print axioms B33.fl_period
#print axioms B33.fl_scale
#print axioms B33.fl_cost
#print axioms B33.fl_power
#print axioms B33.fl_slots
