import Mathlib

namespace B33
open Finset

theorem pair_squares (a b : ℂ) :
    (a+b)^2 + (a-b)^2 = 2*(a^2 + b^2) := by ring

theorem pair_mass (a b : ℂ) :
    ‖a+b‖^2 + ‖a-b‖^2 = 2*(‖a‖^2 + ‖b‖^2) := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re,
    Complex.add_im, Complex.sub_re, Complex.sub_im]
  ring

theorem odd_shell (s : Finset ℕ) (U : ℕ) (w : ℕ → ℝ) :
    (∑ d ∈ s, ((if d ≤ U then w d else 0) -
      (if 2*d ≤ U then w d else 0))) =
      ∑ d ∈ s with d ≤ U ∧ U < 2*d, w d := by
  rw [sum_filter]
  refine sum_congr rfl fun d _ => ?_
  split_ifs <;> first | omega | ring

theorem gcd_energy (s : Finset ℕ) (U : ℕ) (w : ℕ → ℝ)
    (hs : ∀ d ∈ s, 0 < d ∧ d ≤ U) :
    (∑ d ∈ s, ∑ e ∈ s, (d.gcd e : ℝ) * w d * w e) =
    ∑ r ∈ Icc 1 U, (Nat.totient r : ℝ) *
      (∑ d ∈ s, if r ∣ d then w d else 0)^2 := by
  have aux (d e : ℕ) (hd : d ∈ s) :
      (d.gcd e : ℝ) * w d * w e =
      ∑ r ∈ Icc 1 U, (Nat.totient r : ℝ) *
        (if r ∣ d then w d else 0) * (if r ∣ e then w e else 0) := by
    have hp := Nat.gcd_pos_of_pos_left e (hs d hd).1
    have he : (Icc 1 U).filter (fun r => r ∣ d ∧ r ∣ e) = (d.gcd e).divisors := by
      ext r
      simp only [mem_filter, mem_Icc, Nat.mem_divisors, Nat.dvd_gcd_iff]
      constructor
      · exact fun h => ⟨h.2, hp.ne'⟩
      · intro h
        exact ⟨⟨Nat.pos_of_dvd_of_pos h.1.1 (hs d hd).1,
          (Nat.le_of_dvd (hs d hd).1 h.1.1).trans (hs d hd).2⟩, h.1⟩
    have hh : (d.gcd e : ℝ) =
        ∑ r ∈ (Icc 1 U).filter (fun r => r ∣ d ∧ r ∣ e), (Nat.totient r : ℝ) := by
      rw [he]
      exact_mod_cast (Nat.sum_totient (d.gcd e)).symm
    rw [hh, sum_mul, sum_mul, sum_filter]
    refine sum_congr rfl fun r _ => ?_
    split_ifs <;> simp_all only [mul_zero, zero_mul] <;> tauto
  simp_rw [sq, sum_mul, mul_sum]
  rw [sum_comm (s := Icc 1 U)]
  refine sum_congr rfl fun d hd => ?_
  rw [sum_comm (s := Icc 1 U)]
  refine sum_congr rfl fun e _ => ?_
  rw [aux d e hd]
  refine sum_congr rfl fun r _ => ?_
  ring

theorem shell_lower (s t : Finset ℕ) (U : ℕ) (w : ℕ → ℝ)
    (hs : ∀ d ∈ s, 0 < d ∧ d ≤ U) (ht : t ⊆ s)
    (hl : ∀ d ∈ t, U < 2*d) :
    (∑ r ∈ t, (Nat.totient r : ℝ) * (w r)^2) ≤
      ∑ d ∈ s, ∑ e ∈ s, (d.gcd e : ℝ) * w d * w e := by
  rw [gcd_energy s U w hs]
  have sub : t ⊆ Icc 1 U := fun d hd => mem_Icc.mpr (hs d (ht hd))
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg sub (by intros; positivity))
  refine sum_le_sum fun r hr => ?_
  rw [sum_eq_single_of_mem r (ht hr)]
  · simp
  · intro d hd hne
    exact ite_eq_right fun h => hne (Nat.eq_of_dvd_of_lt_two_mul
      (hs d hd).1.ne' h ((hs d hd).2.trans_lt (hl r hr)))

end B33

#print axioms B33.pair_squares
#print axioms B33.pair_mass
#print axioms B33.odd_shell
#print axioms B33.gcd_energy
#print axioms B33.shell_lower
