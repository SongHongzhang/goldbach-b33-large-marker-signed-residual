import Mathlib

namespace B33
open Finset

/-- In the sparse range there are no two different nonnegative solutions. -/
theorem unique_sparse {n p q a b c d : ℕ} (hc : Nat.Coprime p q)
    (hs : n < p * q) (ha : p * a + q * b = n) (hb : p * c + q * d = n) :
    a = c ∧ b = d := by
  have hlt : a < q := lt_of_mul_lt_mul_left (by omega : p * a < p * q) (Nat.zero_le p)
  have hlt' : c < q := lt_of_mul_lt_mul_left (by omega : p * c < p * q) (Nat.zero_le p)
  have hm : Nat.ModEq q (p*a) (p*c) := by
    have he := congrArg (fun k : ℕ => k % q) (ha.trans hb.symm)
    simpa [Nat.ModEq, Nat.add_mul_mod_self_left] using he
  have he := (hm.cancel_left_of_coprime hc.symm).eq_of_lt_of_lt hlt hlt'
  subst c
  refine ⟨rfl, Nat.eq_of_mul_eq_mul_left ?_ (show q * b = q * d by omega)⟩
  exact Nat.pos_of_ne_zero (by intro hz; simp [hz] at hs)

theorem truncated_prime {u a : ℕ} (hu : 1 ≤ u) (ha : Nat.Prime a) (h : u < a) :
    (∑ d ∈ a.divisors.filter (fun d => d ≤ u), (ArithmeticFunction.moebius d : ℝ)) = 1 := by
  have he : a.divisors.filter (fun d => d ≤ u) = {1} := by
    ext d
    simp only [mem_filter, Nat.mem_divisors, ha.ne_zero, ne_eq, not_false_eq_true,
      and_true, mem_singleton]
    rw [Nat.dvd_prime ha]
    omega
  rw [he]
  simp

/-- The rows in t have uncorrected value 1. Only their total absolute
    correction needs to be small. The remaining rows are arbitrary. -/
theorem moment_floor {ι : Type*} (s t : Finset ι) (v z : ι → ℝ) (w : ℝ)
    (ht : t ⊆ s) (hv : ∀ i ∈ s, 0 ≤ v i) (hw : 0 ≤ w)
    (hl : ∀ i ∈ t, w ≤ v i) :
    w * ((t.card : ℝ) - 2 * ∑ i ∈ t, |1 - z i|) ≤ ∑ i ∈ s, v i * z i ^ 2 := by
  calc
    _ = ∑ i ∈ t, w * (1 - 2 * |1 - z i|) := by
      rw [← mul_sum, sum_sub_distrib, ← mul_sum]
      simp
    _ ≤ ∑ i ∈ t, v i * z i ^ 2 := by
      refine sum_le_sum fun i hi => ?_
      have hb : 1 - 2 * |1 - z i| ≤ z i ^ 2 := by
        nlinarith [sq_nonneg (1 - z i), le_abs_self (1 - z i)]
      exact (mul_le_mul_of_nonneg_left hb hw).trans
        (mul_le_mul_of_nonneg_right (hl i hi) (sq_nonneg _))
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg ht fun i hi _ => mul_nonneg (hv i hi) (sq_nonneg _)

end B33

#print axioms B33.unique_sparse
#print axioms B33.truncated_prime
#print axioms B33.moment_floor
