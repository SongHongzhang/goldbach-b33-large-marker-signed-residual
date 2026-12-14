import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction

/-- On a rough integer, below the square of the roughness threshold,
    the only divisors are one and primes. -/
theorem rough_count {a V : ℕ} (ha : 0 < a) (hv : 1 ≤ V)
    (h : ∀ p : ℕ, p.Prime → p ∣ a → V < p^2) :
    (∑ d ∈ a.divisors.filter (fun d => d ≤ V), moebius d) =
      1 - ((a.divisors.filter (fun d => d ≤ V ∧ d.Prime)).card : ℤ) := by
  let S := a.divisors.filter (fun d => d ≤ V ∧ d.Prime)
  have hs : 1 ∉ S := fun h1 => Nat.not_prime_one (mem_filter.mp h1).2.2
  have hf : a.divisors.filter (fun d => d ≤ V) = insert 1 S := by
    ext d
    simp only [S, mem_filter, Nat.mem_divisors, mem_insert]
    constructor
    · rintro ⟨⟨hd,hn⟩,hle⟩
      by_cases he : d = 1
      · exact Or.inl he
      refine Or.inr ⟨⟨hd,hn⟩,hle,?_⟩
      by_contra hnp
      have hp := h d.minFac (Nat.minFac_prime he) ((Nat.minFac_dvd d).trans hd)
      exact (not_le_of_gt hp) ((Nat.minFac_sq_le_self
        (Nat.pos_of_dvd_of_pos hd ha) hnp).trans hle)
    · rintro (rfl|⟨hd,hle,_⟩)
      · exact ⟨⟨one_dvd _,ha.ne'⟩,hv⟩
      · exact ⟨hd,hle⟩
  have he : (∑ d ∈ S, moebius d) = ∑ _d ∈ S, (-1 : ℤ) := by
    apply sum_congr rfl
    intro d hd
    exact moebius_apply_prime (mem_filter.mp hd).2.2
  rw [hf,sum_insert hs,moebius_apply_one,he,sum_const,nsmul_eq_mul]
  change (1 : ℤ) + S.card * (-1) = 1 - S.card
  ring

theorem short_hit {r e U Z : ℕ} (he : e ≤ U) (hr : r*U ≤ Z)
    (hh : U < r*e) : U < r*e ∧ r*e ≤ Z :=
  ⟨hh,(Nat.mul_le_mul_left r he).trans hr⟩

theorem nine_factors {t k : ℝ} (ht : t < 1/2)
    (hl : k * 0.109 ≤ 2*t) : k < 10 := by
  linarith

theorem near_half {q t : ℝ} (hq : q < 1/2) (ht : 1/16 ≤ t)
    (hu : t ≤ 0.109) :
    2*q+1/16 < 1+t ∧
    (t ≤ 0.064 → 4*q+6*t < 77/32 ∧ 2*q+6*t < 47/32) ∧
    4*q+6*t < 85/32 ∧ 2*q+6*t < 53/32 := by
  refine ⟨by linarith,fun h => ⟨by linarith,by linarith⟩,by linarith,by linarith⟩

end B33

#print axioms B33.rough_count
#print axioms B33.short_hit
#print axioms B33.nine_factors
#print axioms B33.near_half
