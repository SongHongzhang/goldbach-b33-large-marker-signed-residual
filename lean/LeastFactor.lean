import Mathlib

namespace B33
open Finset ArithmeticFunction
open scoped ArithmeticFunction

def leastCut (x a : ℕ) : ℤ := ∑ d ∈ a.divisors.filter (fun d => d ≤ x), moebius d

theorem least_insert {p a x : ℕ} (hp : p.Prime) (hc : p.Coprime a) :
    leastCut x (p*a) = leastCut x a - leastCut (x/p) a := by
  unfold leastCut
  rw [sum_filter, Nat.divisors_mul, Finset.mul_def, sum_image hc.mul_injOn_divisors,
    sum_product, Nat.Prime.divisors hp, sum_insert (by simp [hp.ne_one.symm]),
    sum_singleton, sub_eq_add_neg, sum_filter, sum_filter, ← sum_neg_distrib]
  simp only [one_mul]
  congr 1
  refine sum_congr rfl fun d hd => ?_
  have hpd := hc.coprime_dvd_right (Nat.dvd_of_mem_divisors hd)
  rw [isMultiplicative_moebius.map_mul_of_coprime hpd, moebius_apply_prime hp,
    neg_one_mul]
  simp only [Nat.le_div_iff_mul_le hp.pos, mul_comm d p]
  split <;> simp

theorem least_vanish {s b x : ℕ} (hs : 1 < s) (hx : s ≤ x) (hb : 0 < b)
    (hr : ∀ d : ℕ, d ∣ b → d ≤ x → d = 1) :
    leastCut x (s*b) = 0 := by
  have hh : (s*b).divisors.filter (fun d => d ≤ x) = s.divisors := by
    ext d
    rw [mem_filter, Nat.mem_divisors, Nat.mem_divisors]
    constructor
    · rintro ⟨⟨hd,hn⟩,hx'⟩
      have hcop : d.Coprime b := hr _ (Nat.gcd_dvd_right d b)
        ((Nat.gcd_le_left b (Nat.pos_of_dvd_of_pos hd (Nat.pos_of_ne_zero hn))).trans hx')
      exact ⟨hcop.dvd_of_dvd_mul_right hd, by omega⟩
    · rintro ⟨hd,hn⟩
      exact ⟨⟨dvd_mul_of_dvd_left hd _, mul_ne_zero hn hb.ne'⟩,
        (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd).trans hx⟩
  rw [leastCut, hh, ← coe_mul_zeta_apply, moebius_mul_coe_zeta,
    ArithmeticFunction.one_apply_ne hs.ne']

theorem least_budget {n u q t l : ℝ} (h : q^2*u*l ≤ n) (ht : t ≤ u)
    (hl : 0 ≤ l) : q^2*t*l ≤ n :=
  (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ht (sq_nonneg q)) hl).trans h

theorem least_rankin {c w d : ℝ} (hc : 0 < c) (hw : 0 < w) (hd : 2*c*d ≤ Real.log w) :
    d*w ≤ Real.log w / (2*c*w) * w^2 := by
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right hd (sq_nonneg w)]

#print axioms least_insert
#print axioms least_vanish
#print axioms least_budget
#print axioms least_rankin
end B33
