import Mathlib

namespace B33
open Finset

/-- A zero difference in the square forces the short variables to coincide. -/
theorem spike_diagonal {q m t u z : ℕ} (ht : t < q) (hu : u < q)
    (hc : q.Coprime z) (he : m*t = z) (h : m*u ≡ z [MOD q]) : u = t := by
  subst z
  have hd : q.Coprime m := (Nat.coprime_mul_iff_right.mp hc).1
  have h' := Nat.ModEq.cancel_left_of_coprime hd h
  change u % q = t % q at h'
  rwa [Nat.mod_eq_of_lt hu, Nat.mod_eq_of_lt ht] at h'

/-- The exclusions for the first divisor are one coprimality condition. -/
theorem exclusions {u g v z b t : ℕ} :
    u.Coprime (g*v*z*b*t) ↔
    u.Coprime g ∧ u.Coprime v ∧ u.Coprime z ∧ u.Coprime b ∧ u.Coprime t := by
  simp only [Nat.coprime_mul_iff_right, and_assoc]

theorem separate_zero (S : Finset ℕ) (a : ℕ → ℂ) (c : ℂ)
    (g x y : ℕ) :
    (∑ u ∈ S, c * a u / ((g : ℂ) * x * y * u)) =
      c / ((g : ℂ) * x * y) * ∑ u ∈ S, a u / u := by
  rw [Finset.mul_sum]
  refine sum_congr rfl fun u _ => ?_
  rw [div_mul_div_comm]

/-- The small-divisor block has no retained nonzero frequency.
    The other three estimates are for the second square. -/
theorem right_budget {q j t z g : ℝ} (hq : q ≤ 465/1000)
    (hj : j ≤ 1/16) (hz : 9999/10000 ≤ z)
    (hc : 7*q + 5*t ≤ 3498/1000) :
    let h := 2*q + 2*j - g - z + t
    2*q + 2*(5/1000) - z + t ≤ -11/1000 ∧
    h - (j-g) - (t-g) ≤ g - 74/10000 ∧
    2*h + (t-q)/2 ≤ -8/10000 - 2*g ∧
    2*h - q ≤ -188/1000 - 2*g := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.spike_diagonal
#print axioms B33.exclusions
#print axioms B33.separate_zero
#print axioms B33.right_budget
