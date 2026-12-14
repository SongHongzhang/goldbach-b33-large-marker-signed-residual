import Mathlib

namespace B33
open Finset

theorem totient_pair (U d e : ℕ) (hd : d ∈ Icc 1 U) (x y : ℝ) :
    (∑ r ∈ Icc 1 U, (r.totient : ℝ) * ((if r ∣ d then x else 0) *
        (if r ∣ e then y else 0))) = (d.gcd e : ℝ) * (x*y) := by
  have hpos : 0 < d := (mem_Icc.mp hd).1
  have hg : 0 < d.gcd e := Nat.gcd_pos_of_pos_left _ hpos
  have hf : (Icc 1 U).filter (fun r => r ∣ d ∧ r ∣ e) = (d.gcd e).divisors := by
    ext r
    rw [mem_filter, Nat.mem_divisors, Nat.dvd_gcd_iff, and_iff_left hg.ne']
    refine and_iff_right_of_imp fun h => mem_Icc.mpr ⟨?_, ?_⟩
    · exact Nat.pos_of_dvd_of_pos h.1 hpos
    · exact (Nat.le_of_dvd hpos h.1).trans (mem_Icc.mp hd).2
  have ht : (↑(d.gcd e) : ℝ) = ∑ r ∈ (d.gcd e).divisors, (r.totient : ℝ) := by
    exact_mod_cast (Nat.sum_totient (d.gcd e)).symm
  rw [ht, ← hf, sum_mul, sum_filter]
  refine sum_congr rfl fun r _ => ?_
  by_cases ha : r ∣ d <;> by_cases hb : r ∣ e <;> simp [ha, hb]

theorem totient_square (U : ℕ) (w : ℕ → ℝ) :
    (∑ r ∈ Icc 1 U, (r.totient : ℝ) * (∑ d ∈ Icc 1 U, if r ∣ d then w d else 0)^2) =
      ∑ d ∈ Icc 1 U, ∑ e ∈ Icc 1 U, (↑(d.gcd e) : ℝ) * (w d * w e) := by
  simp only [sq, sum_mul_sum]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun d hd => ?_
  rw [sum_comm]
  exact sum_congr rfl fun e _ => totient_pair U d e hd _ _

theorem sparse_first_moment {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, |f i|)^2 ≤
      ((s.filter (fun i => f i ≠ 0)).card : ℝ) * (∑ i ∈ s, (f i)^2) := by
  let t := s.filter (fun i => f i ≠ 0)
  have h₁ : ∑ i ∈ t, |f i| = ∑ i ∈ s, |f i| := by
    apply sum_subset (filter_subset _ _)
    intro i hi ht
    simp_all
  have h₂ : ∑ i ∈ t, (f i)^2 = ∑ i ∈ s, (f i)^2 := by
    apply sum_subset (filter_subset _ _)
    intro i hi ht
    simp_all [t]
  rw [← h₁, ← h₂]
  simpa [t] using sum_mul_sq_le_sq_mul_sq t (fun _ => (1:ℝ)) (fun i => |f i|)

/-- Alternating inclusion-exclusion through order k for a positive number of hits. -/
theorem truncated_hits (r k : ℕ) :
    ∑ j ∈ range (k+1), (-1:ℤ)^j * (↑((r+1).choose j) : ℤ) =
      (-1:ℤ)^k * (↑(r.choose k) : ℤ) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, ih, Nat.choose_succ_succ, Nat.cast_add, pow_succ]
    ring

theorem even_sieve (r k : ℕ) :
    (if r=0 then (1:ℤ) else 0) ≤
      ∑ j ∈ range (2*k+1), (-1:ℤ)^j * (↑(r.choose j) : ℤ) := by
  cases r with
  | zero =>
    rw [sum_eq_single 0]
    · simp
    · intro j _ hj
      rw [Nat.choose_eq_zero_of_lt (Nat.pos_of_ne_zero hj)]
      simp
    · simp
  | succ r =>
    rw [truncated_hits, pow_mul]
    simp

end B33

#print axioms B33.totient_pair
#print axioms B33.totient_square
#print axioms B33.sparse_first_moment
#print axioms B33.truncated_hits
#print axioms B33.even_sieve
