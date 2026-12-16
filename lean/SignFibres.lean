import Mathlib

namespace B33

open Finset

theorem fibre_join {ι : Type*} [Fintype ι] (x : ι → ℤ)
    (s : Finset (ι → ℤ)) (hx : x ∈ s) (f : ℤ → ℝ) :
    (∑ y ∈ s, f (∑ i, y i) * ∏ i, (if y i = x i then (1 : ℝ) else 0)) =
      f (∑ i, x i) := by
  classical
  rw [sum_eq_single_of_mem x hx]
  · simp
  · intro b _ hb
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hb
    rw [prod_eq_zero (mem_univ i) (ite_eq_right hi), mul_zero]

theorem prime_average_gap {p q n a g : ℕ} (hp : a*p ≡ n [MOD g])
    (hq : a*q ≡ n [MOD g]) :
    n*p ≡ n*q [MOD g] := by
  calc
    n*p ≡ a*q*p [MOD g] := hq.symm.mul_right _
    _ = a*p*q := by ring
    _ ≡ n*q [MOD g] := hp.mul_right _

theorem prefix_exponent {r s : ℝ} (hr : r ≤ 1/16) (hs : s < 0.015)
    (h : s = 0 ∨ r < 0.015) :
    r+s ≤ 1/16 := by
  rcases h with h | h <;> linarith

theorem smooth_remainder {r s : ℝ} (hr : r < 0.015) (hs : s ≤ 0.04) :
    r+s < 1/16 := by linarith

theorem counted_gap {g p c : ℝ} (hg : 0 < g) (hp : 0 < p) (hc : 0 < c) :
    p * (p/(g/c)) / g = p^2 * (c/g^2) := by
  field_simp

theorem fibre_cost {n k : ℝ} (hn : 1 < n) :
    Real.log ((Real.log n) ^ k) = k * Real.log (Real.log n) := by
  have h := Real.log_pos hn
  rw [Real.log_rpow h]

#print axioms fibre_join
#print axioms prime_average_gap
#print axioms prefix_exponent
#print axioms smooth_remainder
#print axioms counted_gap
#print axioms fibre_cost
end B33
