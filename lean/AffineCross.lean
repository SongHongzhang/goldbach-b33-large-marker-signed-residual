import Mathlib

namespace B33
open Finset

theorem ac_affine {p q n m t : ℕ} (hp : 0 < p) (hc : Nat.Coprime p q)
    (hm : m ≤ n) (ht : t ≤ n) :
    (q : ℤ)*m-p*t = ((q : ℤ)-p)*n ↔ ∃ v : ℕ, m+p*v=n ∧ t+q*v=n := by
  constructor
  · intro h
    have hh : q*(n-m) = p*(n-t) := by
      zify [hm, ht]
      linarith
    obtain ⟨v, hv⟩ := hc.dvd_mul_left.mp (show p ∣ q*(n-m) by rw [hh]; simp)
    have he : n-t = q*v := by
      apply Nat.eq_of_mul_eq_mul_left hp
      rw [← hh, hv, mul_left_comm]
    exact ⟨v, by omega, by omega⟩
  · rintro ⟨v, hv, he⟩
    zify at hv he
    linear_combination (q : ℤ)*hv - (p : ℤ)*he

theorem ac_shift {p q n : ℤ} (h : p ≠ q) (hn : n ≠ 0) :
    (q-p)*n ≠ 0 := mul_ne_zero (sub_ne_zero.mpr h.symm) hn

theorem ac_gcd (r a z : ℕ) (h : Nat.Coprime a z) :
    Nat.gcd r a * Nat.gcd r z ∣ Nat.gcd r (a*z) := by
  have hc := h.coprime_dvd_left (Nat.gcd_dvd_right r a)
  have hd := hc.coprime_dvd_right (Nat.gcd_dvd_right r z)
  exact Nat.dvd_gcd (hd.mul_dvd_of_dvd_of_dvd (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_left _ _))
    (Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_right _ _))

theorem ac_spectrum {a y u l b : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ 0.573975)
    (hu : 0.19065 ≤ u) (hv : u ≤ 0.21055)
    (hl' : l ≤ 0.0139) (hb : 1 ≤ b) (ht : b ≤ 1+l) :
    let h := a+y+l-1
    h-u ≤ -2*l-0.001 ∧ 2*h-y-l ≤ -2*l-0.001 ∧
    (max a y+y)/2+l+1.5*u-(1+l)+7*b/128+max 0 (b/2-2*u)/4+
      7*(1+l-b)/64 ≤ -2*l-0.001 := by
  dsimp
  have hm := max_le ha hy
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

theorem ac_sparse {B H A : ℝ} :
    (B/A^2)*(B*H^2/A^2) = (B*H/A^2)^2 := by ring

theorem ac_budget {n A T L : ℝ} (ha : 0 < A) (ht : 0 < T) :
    (n/A)*(n*L+A^2*(n/(A*T))) = n^2*(L/A+1/T) := by
  field_simp

end B33

#print axioms B33.ac_affine
#print axioms B33.ac_shift
#print axioms B33.ac_gcd
#print axioms B33.ac_spectrum
#print axioms B33.ac_sparse
#print axioms B33.ac_budget
