import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction

/-- Passing to the radical preserves every truncated Moebius sum. -/
theorem cutoff_radical {n : ℕ} (hn : n ≠ 0) (U : ℕ) :
    let R := ∏ p ∈ n.primeFactors, p
    (∑ d ∈ n.divisors.filter (fun d => d ≤ U), moebius d) =
    ∑ d ∈ R.divisors.filter (fun d => d ≤ U), moebius d := by
  intro R
  have hR : Squarefree R := n.squarefree_prod_primeFactors
  symm
  refine sum_subset (filter_subset_filter _ (Nat.divisors_subset_of_dvd hn
    n.prod_primeFactors_dvd)) ?_
  intro d hd h
  obtain ⟨hd,hU⟩ := mem_filter.mp hd
  apply moebius_eq_zero_of_not_squarefree
  intro hs
  apply h
  refine mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨?_,hR.ne_zero⟩,hU⟩
  rw [← Nat.prod_primeFactors_of_squarefree hs]
  exact prod_dvd_prod_of_subset _ _ _ (Nat.primeFactors_mono (Nat.dvd_of_mem_divisors hd) hn)

/-- The complementary cutoff is strict at the upper endpoint. -/
theorem cutoff_reverse {n : ℕ} (hn : Squarefree n) (hne : n ≠ 1) (U : ℕ) :
    (∑ d ∈ n.divisors.filter (fun d => d ≤ U), moebius d) =
    -moebius n * ∑ h ∈ n.divisors.filter (fun h => U*h < n), moebius h := by
  have hzero : ∑ d ∈ n.divisors, moebius d = 0 := by
    rw [← coe_mul_zeta_apply, moebius_mul_coe_zeta, one_apply_ne hne]
  have hw := sum_filter_add_sum_filter_not n.divisors (fun d => d ≤ U) moebius
  rw [hzero] at hw
  rw [eq_neg_of_add_eq_zero_left hw, neg_mul, neg_inj, sum_filter, sum_filter, mul_sum]
  rw [← Nat.sum_div_divisors n (fun d => if ¬d ≤ U then moebius d else 0)]
  refine sum_congr rfl fun h hh => ?_
  have hd := Nat.dvd_of_mem_divisors hh
  have hp := Nat.pos_of_mem_divisors hh
  have he := Nat.div_mul_cancel hd
  have hi : ¬n / h ≤ U ↔ U*h < n := by
    rw [not_le, ← Nat.mul_lt_mul_right hp, he]
  simp only [hi]
  split
  · have hc : (n/h).Coprime h := Nat.coprime_of_squarefree_mul (by rwa [he])
    have hsf : Squarefree h := hn.squarefree_of_dvd hd
    have hm := isMultiplicative_moebius.2 hc
    rw [he] at hm
    rw [hm, mul_assoc, ← sq, moebius_sq_eq_one_of_squarefree hsf, mul_one]
  · rw [mul_zero]

/-- The congruence for the right marker after fixing the short divisor. -/
theorem band_progression {v E n q r : ℕ} (hE : 0 < E)
    (hq : v*q ≡ n [MOD E]) (hr : v*r ≡ n [MOD E]) :
    E.gcd v ∣ n ∧ q ≡ r [MOD E / E.gcd v] := by
  have h : v*q ≡ n [MOD E.gcd v] := hq.of_dvd (Nat.gcd_dvd_left E v)
  exact ⟨Nat.modEq_zero_iff_dvd.mp (h.symm.trans
    (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left (Nat.gcd_dvd_right E v) q))),
    (hq.trans hr.symm).cancel_left_div_gcd hE⟩

theorem band_prefix {u y w h V : ℕ} (hh : h ∣ w) (hy : w/h ≤ y) (hv : u*h ≤ V) :
    u*w ≤ V*y := by
  calc
    u*w = u*h*(w/h) := by rw [mul_assoc, Nat.mul_div_cancel' hh]
    _ ≤ _ := Nat.mul_le_mul hv hy

/-- Above a roughness threshold whose square exceeds U, only one
    distinct prime from b can occur in a contributing divisor. -/
theorem cutoff_rough_product {D b U : ℕ} (hc : b.Coprime D) (hb : b ≠ 0)
    (h : ∀ p : ℕ, p.Prime → p ∣ b → U < p^2) :
    (∑ d ∈ (D*b).divisors.filter (fun d => d ≤ U), moebius d) =
    (∑ d ∈ D.divisors.filter (fun d => d ≤ U), moebius d) -
    ∑ p ∈ b.divisors.filter (fun p => p ≤ U ∧ p.Prime),
      ∑ d ∈ D.divisors.filter (fun d => p*d ≤ U), moebius d := by
  let S := b.divisors.filter (fun p => p ≤ U ∧ p.Prime)
  have hs : 1 ∉ S := fun ht => Nat.not_prime_one (mem_filter.mp ht).2.2
  have hsub : insert 1 S ⊆ b.divisors :=
    insert_subset (Nat.one_mem_divisors.mpr hb) (filter_subset _ _)
  rw [mul_comm D b, sum_filter, Nat.divisors_mul, Finset.mul_def,
    sum_image hc.mul_injOn_divisors, sum_product]
  rw [← sum_subset hsub (f := fun p => ∑ d ∈ D.divisors,
    if p*d ≤ U then moebius (p*d) else 0) (by
      intro p hp hp'
      refine sum_eq_zero fun d hd => ?_
      split
      next hl =>
        exfalso
        have hle := (Nat.le_mul_of_pos_right p (Nat.pos_of_mem_divisors hd)).trans hl
        have hne : p ≠ 1 := fun he => hp' (mem_insert.mpr (.inl he))
        apply hp'
        refine mem_insert.mpr (.inr (mem_filter.mpr ⟨hp,hle,?_⟩))
        by_contra hnp
        exact (not_le_of_gt (h p.minFac (Nat.minFac_prime hne)
          ((Nat.minFac_dvd p).trans (Nat.dvd_of_mem_divisors hp))))
          ((Nat.minFac_sq_le_self (Nat.pos_of_mem_divisors hp) hnp).trans hle)
      next => rfl)]
  rw [sum_insert hs, sub_eq_add_neg, ← sum_neg_distrib]
  simp only [one_mul]
  rw [← sum_filter]
  congr 1
  refine sum_congr rfl fun p hp => ?_
  rw [sum_filter, ← sum_neg_distrib]
  refine sum_congr rfl fun d hd => ?_
  obtain ⟨hp,_,hp'⟩ := mem_filter.mp hp
  have hpd := (hc.coprime_dvd_left (Nat.dvd_of_mem_divisors hp)).coprime_dvd_right
    (Nat.dvd_of_mem_divisors hd)
  rw [isMultiplicative_moebius.2 hpd, moebius_apply_prime hp']
  split <;> ring

end B33

#print axioms B33.cutoff_radical
#print axioms B33.cutoff_reverse
#print axioms B33.band_progression
#print axioms B33.band_prefix
#print axioms B33.cutoff_rough_product
