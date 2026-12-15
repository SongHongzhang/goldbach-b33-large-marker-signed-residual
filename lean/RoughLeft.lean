import Mathlib

namespace B33
open Finset

open ArithmeticFunction Finset

theorem rh_budget {a y u l b : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ 0.573975)
    (hu : y-u ≤ 0.373375) (hv : u ≤ 0.21055)
    (hl : l ≤ 0.0164) (hb : 1 ≤ b) (ht : b ≤ 1+l) :
    let h := a+y+l-1
    h-u ≤ -2*l-0.00004 ∧ 2*h-y-l ≤ -2*l-0.00004 ∧
    (max a y+y)/2+l+1.5*u-(1+l)+7*b/128+max 0 (b/2-2*u)/4+
      7*(1+l-b)/64 ≤ -2*l-0.00004 := by
  dsimp
  have hm := max_le ha hy
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

theorem rh_rough {s t b : ℕ} (hs : 0 < s) (ht : 0 < t)
    (h : ∀ d ≤ b, Nat.Coprime d t) :
    (s*t).divisors.filter (fun d => d ≤ b) = s.divisors.filter (fun d => d ≤ b) := by
  ext d
  simp only [mem_filter, Nat.mem_divisors, (Nat.mul_pos hs ht).ne', hs.ne', ne_eq,
    not_false_eq_true, and_true]
  exact ⟨fun ⟨hd, hb⟩ => ⟨(h d hb).dvd_mul_right.mp hd, hb⟩,
    fun ⟨hd, hb⟩ => ⟨dvd_mul_of_dvd_left hd t, hb⟩⟩

theorem rh_total {s b : ℕ} (h : s ≤ b) :
    (∑ d ∈ s.divisors.filter (fun d => d ≤ b), moebius d) =
      if s = 1 then 1 else 0 := by
  have he : s.divisors.filter (fun d => d ≤ b) = s.divisors :=
    filter_true_of_mem fun d hd => (Nat.le_of_dvd
      (Nat.pos_of_ne_zero (Nat.mem_divisors.mp hd).2) (Nat.mem_divisors.mp hd).1).trans h
  rw [he, ← coe_mul_zeta_apply, moebius_mul_coe_zeta, ArithmeticFunction.one_apply]

theorem rh_tail {s v u : ℕ} (h : u < v*s) (hv : 0 < v) :
    u / v < s := (Nat.div_lt_iff_lt_mul hv).mpr (by rwa [mul_comm])

theorem rh_slots {a v t : ℝ} (ha : 0.56955 < a) (hv : 0.05255 < v)
    (ht : a+v+t ≤ 1) : t < 24*0.0164 ∧ 0.0625-v < 0.0164 := by
  constructor <;> linarith

theorem rh_filter {p m : ℕ} (hp : p.Prime) (hm : 0 < m) (h : ¬ p ∣ m) :
    (p*m).divisors.filter (fun d => ¬ p ∣ d) = m.divisors := by
  ext d
  rw [mem_filter, Nat.mem_divisors, Nat.mem_divisors]
  constructor
  · rintro ⟨⟨hd,_⟩, hpd⟩
    exact ⟨(hp.coprime_iff_not_dvd.mpr hpd).symm.dvd_mul_left.mp hd, hm.ne'⟩
  · rintro ⟨hd,_⟩
    exact ⟨⟨dvd_mul_of_dvd_right hd p, (Nat.mul_pos hp.pos hm).ne'⟩,
      fun he => h (he.trans hd)⟩

end B33

#print axioms B33.rh_budget
#print axioms B33.rh_rough
#print axioms B33.rh_total
#print axioms B33.rh_tail
#print axioms B33.rh_slots
#print axioms B33.rh_filter
