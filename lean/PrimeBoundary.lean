import Mathlib

namespace B33

open ArithmeticFunction Finset
open scoped ArithmeticFunction

/-- Pair e with pe. The cap is inclusive and p may divide a more than once. -/
theorem prime_boundary {a p : ℕ} (hp : p.Prime) (ha : p ∣ a) (U : ℕ) :
    (∑ d ∈ a.divisors.filter (fun d => d ≤ U), moebius d) =
      ∑ e ∈ a.divisors.filter (fun e => e ≤ U ∧ ¬p ∣ e ∧ U < p*e), moebius e := by
  let s := a.divisors.filter (fun d => d ≤ U)
  let u := s.filter (fun d => p ∣ d)
  let v := s.filter (fun e => ¬ p ∣ e)
  let l := v.filter (fun e => p*e ≤ U)
  have hsub : l.image (fun e => p*e) ⊆ u := by
    intro d hd
    obtain ⟨e,he,rfl⟩ := mem_image.mp hd
    simp only [l,v,s,mem_filter,Nat.mem_divisors] at he
    have hc := hp.coprime_iff_not_dvd.mpr he.1.2
    exact mem_filter.mpr ⟨mem_filter.mpr ⟨Nat.mem_divisors.mpr
      ⟨hc.mul_dvd_of_dvd_of_dvd ha he.1.1.1.1,he.1.1.1.2⟩,he.2⟩,dvd_mul_right p e⟩
  have hu : ∑ d ∈ u, moebius d = -(∑ e ∈ l, moebius e) := by
    rw [← sum_subset hsub (f := fun d => moebius d) (by
      intro d hd hn
      obtain ⟨hs,hp'⟩ := mem_filter.mp hd
      obtain ⟨e,rfl⟩ := hp'
      have he : p ∣ e := by
        by_contra h
        apply hn
        apply mem_image.mpr
        refine ⟨e, ?_, rfl⟩
        obtain ⟨hm,hU⟩ := mem_filter.mp hs
        obtain ⟨hdv,hne⟩ := Nat.mem_divisors.mp hm
        have hd' := dvd_mul_left e p
        have hle := Nat.le_mul_of_pos_left e hp.pos
        exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_filter.mpr
          ⟨Nat.mem_divisors.mpr ⟨hd'.trans hdv,hne⟩,hle.trans hU⟩,h⟩,hU⟩
      apply moebius_eq_zero_of_not_squarefree
      intro h
      exact hp.ne_one (Nat.isUnit_iff.mp (h p (mul_dvd_mul_left p he))))]
    rw [sum_image (fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_left hp.pos h), ← sum_neg_distrib]
    apply sum_congr rfl
    intro e he
    have h := (mem_filter.mp (mem_filter.mp he).1).2
    rw [isMultiplicative_moebius.2 (hp.coprime_iff_not_dvd.mpr h), moebius_apply_prime hp]
    ring
  have hv : v.filter (fun e => ¬ p*e ≤ U) =
      a.divisors.filter (fun e => e ≤ U ∧ ¬p ∣ e ∧ U < p*e) := by
    ext e
    simp only [v,s,mem_filter,not_le,and_assoc]
  rw [← hv]
  have h₁ : (∑ d ∈ u, moebius d) + (∑ e ∈ v, moebius e) = ∑ d ∈ s, moebius d :=
    sum_filter_add_sum_filter_not s (fun d => p ∣ d) moebius
  have h₂ : (∑ e ∈ l, moebius e) + (∑ e ∈ v.filter (fun e => ¬ p*e ≤ U), moebius e) =
      ∑ e ∈ v, moebius e := sum_filter_add_sum_filter_not v (fun e => p*e ≤ U) moebius
  rw [← h₁, hu, ← h₂]
  ring

theorem rough_sign {a U : ℕ} (ha : a ≠ 0) (hu : 1 ≤ U)
    (h : ∀ p : ℕ, p.Prime → p ∣ a → U < p) :
    (∑ d ∈ a.divisors.filter (fun d => d ≤ U), moebius d) = 1 := by
  have hf : a.divisors.filter (fun d => d ≤ U) = {1} := by
    ext d
    simp only [mem_filter, Nat.mem_divisors, mem_singleton]
    constructor
    · rintro ⟨⟨hd,_⟩,hle⟩
      by_contra hn
      have hh := h d.minFac (Nat.minFac_prime hn) ((Nat.minFac_dvd d).trans hd)
      have hdpos := Nat.pos_of_dvd_of_pos hd (Nat.pos_of_ne_zero ha)
      have hle' := Nat.le_of_dvd hdpos (Nat.minFac_dvd d)
      omega
    · rintro rfl
      exact ⟨⟨one_dvd _,ha⟩,hu⟩
  rw [hf,sum_singleton,moebius_apply_one]

theorem boundary_support {a p U : ℕ} (hp : p.Prime) (ha : p ∣ a)
    (hc : (∑ d ∈ a.divisors.filter (fun d => d ≤ U), moebius d) ≠ 0) :
    ∃ e ∈ a.divisors, e ≤ U ∧ ¬p ∣ e ∧ U < p*e ∧ Squarefree e := by
  rw [prime_boundary hp ha] at hc
  obtain ⟨e,he,hμ⟩ := exists_ne_zero_of_sum_ne_zero hc
  obtain ⟨hd,hu,hn,hl⟩ := mem_filter.mp he
  exact ⟨e, hd, hu, hn, hl, moebius_ne_zero_iff_squarefree.mp hμ⟩

theorem unique_large_prime {m p q n : ℕ} (hm : 0 < m) (hu : m < n)
    (hp : p.Prime) (hpd : p ∣ m) (hq : q.Prime) (hqd : q ∣ m)
    (hp' : n ≤ p^2) (hq' : n ≤ q^2) : p=q := by
  by_contra hn
  have hc := hp.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq hp hq).mp hn)
  have hle := Nat.le_of_dvd hm (hc.mul_dvd_of_dvd_of_dvd hpd hqd)
  rcases le_total p q with h | h
  · have he := Nat.mul_le_mul_left p h
    nlinarith
  · have he := Nat.mul_le_mul_right q h
    nlinarith

end B33

#print axioms B33.prime_boundary
#print axioms B33.rough_sign

#print axioms B33.boundary_support
#print axioms B33.unique_large_prime
