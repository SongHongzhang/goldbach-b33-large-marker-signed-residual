import Mathlib

namespace B33
open Finset

/-- The two divisors of n need not be coprime. -/
theorem shift_complement {n z b : ℕ} (hz : 0 < z) (hzn : z ∣ n) (hb : b ∣ n) :
    z / z.gcd b ∣ n / b := by
  rw [Nat.dvd_div_iff_mul_dvd hb]
  have h : z.gcd b * (b * (z / z.gcd b)) = z.gcd b * z.lcm b := by
    rw [Nat.gcd_mul_lcm, mul_left_comm, Nat.mul_div_cancel' (Nat.gcd_dvd_left z b), mul_comm]
  have he := Nat.mul_left_cancel (Nat.gcd_pos_of_pos_left b hz) h
  have ht := Nat.lcm_dvd hzn hb
  rw [← he] at ht
  simpa [mul_comm] using ht

theorem shift_invariant {z b F ν : ℕ} :
    let d := z.gcd b
    z / d * (d * ν) = z * ν ∧ F.gcd (z / d) ∣ F.gcd z := by
  dsimp
  rw [← mul_assoc, Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)]
  exact ⟨rfl, Nat.dvd_gcd (Nat.gcd_dvd_left ..)
    ((Nat.gcd_dvd_right ..).trans (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left ..)))⟩

theorem shift_extension (s : Finset ℕ) {d : ℕ} (hd : 0 < d)
    (f g : ℕ → ℂ) (h : ∀ i ∈ s, g (d*i) = f i) :
    ∑ j ∈ s.image (d * ·), ‖g j‖^2 = ∑ i ∈ s, ‖f i‖^2 := by
  rw [sum_image (fun _ _ _ _ he => Nat.mul_left_cancel hd he)]
  exact sum_congr rfl (fun i hi => by rw [h i hi])

theorem shift_gaps {p q i j x y : ℝ} (hs : p+q ≤ 1.05)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16)
    (hx : 0.10775 < x) (hx' : x < 0.11255)
    (hy : 0.17025 < y) (hy' : y < 0.17505) :
    let h := p+q+i+j-1
    h ≤ 0.175 ∧ h+0.00005 < x+i+j ∧ x+i+j < 0.23755 ∧
    h+0.00005 < y+i ∧ y+i < 0.23755 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

noncomputable def shiftCost (h u b : ℝ) : ℝ :=
  (h-1)/2+1.5*u+(7/128)*(1-b)+max 0 ((1-b)/2-2*u)/4+max 0 (h+b-u)/2

theorem shift_gain {h u b : ℝ} (hh : h ≤ 0.175) (hu : u ≤ 0.23755)
    (hb : 0.027 ≤ b) (hb' : b ≤ 0.073) :
    shiftCost h u b ≤ -0.00011 := by
  unfold shiftCost
  rw [max_def, max_def]
  split_ifs <;> linarith

theorem shift_trim {h u b : ℝ} (hh : h ≤ 0.175) (hu : u ≤ 0.24030)
    (hb : 0.049 ≤ b) (hb' : b ≤ 0.051) :
    shiftCost h u b ≤ -0.00004 := by
  unfold shiftCost
  rw [max_def, max_def]
  split_ifs <;> linarith

theorem shift_monotone {h h' u u' b : ℝ} (hh : h ≤ h') (hu : u ≤ u') :
    shiftCost h u b ≤ shiftCost h' u' b := by
  unfold shiftCost
  have a := le_max_left (0:ℝ) ((1-b)/2-2*u')
  have c := le_max_right (0:ℝ) ((1-b)/2-2*u')
  have d := le_max_left (0:ℝ) (h'+b-u')
  have e := le_max_right (0:ℝ) (h'+b-u')
  rw [max_def 0 ((1-b)/2-2*u), max_def 0 (h+b-u)]
  split_ifs <;> linarith

theorem shift_square {F z v : ℕ} (hv : v ∣ z^2) :
    Nat.gcd F v ∣ (Nat.gcd F z)^2 := by
  have h : Nat.gcd F v ∣ Nat.gcd F (z^2) :=
    Nat.dvd_gcd (Nat.gcd_dvd_left ..) ((Nat.gcd_dvd_right ..).trans hv)
  exact h.trans (gcd_pow_right_dvd_pow_gcd (a := F) (b := z) (k := 2))

theorem shift_square_budget {h u b : ℝ} (hh : h ≤ 0.174) (hu : u ≤ 0.23655)
    (hb : 0.047 ≤ b) (hb' : b ≤ 0.063) :
    (h-1)/2+1.5*u+(7/128)*(1+b)+max 0 ((1-b)/2-2*u)/4 ≤ -0.00004 := by
  rw [max_def]
  split <;> linarith

end B33

#print axioms B33.shift_complement
#print axioms B33.shift_invariant
#print axioms B33.shift_extension
#print axioms B33.shift_gaps
#print axioms B33.shift_gain
#print axioms B33.shift_trim
#print axioms B33.shift_monotone
#print axioms B33.shift_square
#print axioms B33.shift_square_budget
