import Mathlib

namespace B33
open Finset

/-- The adapted exponents for the sum of fixed-modulus energies. -/
theorem high_row_budget {q t j : ℝ}
    (hq : q ≤ 0.468) (hl : 0.065 ≤ t)
    (ht : t ≤ 0.067) (hj : j ≤ 1/16) :
    let h := 2*q+j+t-1
    j-t ≤ -0.0025 ∧ 2*q+2*j-1-t ≤ -0.004 ∧
    h-t ≤ -0.0015 ∧ 2*h+(t-q)/2 ≤ -0.0695 ∧
    2*h-q ≤ -0.337 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

/-- At most one solution per marker pair once the product reaches n. -/
theorem single_high_row {p q u v u' v' n : ℕ} (h : p.Coprime q)
    (hq : 0 < q) (hv : 0 < v) (hv' : 0 < v')
    (he : p*u + q*v = n) (he' : p*u' + q*v' = n)
    (hn : n ≤ p*q) : u = u' ∧ v = v' := by
  have hu : u < q := Nat.lt_of_mul_lt_mul_left
    (show p*u < p*q by have := Nat.mul_pos hq hv; omega)
  have hu' : u' < q := Nat.lt_of_mul_lt_mul_left
    (show p*u' < p*q by have := Nat.mul_pos hq hv'; omega)
  have hc : p*u ≡ p*u' [MOD q] := by
    have heq : (p*u + q*v) % q = (p*u' + q*v') % q := by rw [he,he']
    simpa [Nat.ModEq,Nat.add_mod] using heq
  have hh : u ≡ u' [MOD q] := Nat.ModEq.cancel_left_of_coprime h.symm hc
  have heq : u = u' := by simpa [Nat.ModEq,Nat.mod_eq_of_lt hu,Nat.mod_eq_of_lt hu'] using hh
  subst u'
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hq (by omega)⟩

/-- Convert a weighted count after discarding bad representations. -/
theorem retain_representations {ι : Type*} (s : Finset ι)
    (w : ι → ℝ) {L C K : ℝ}
    (hw : ∀ i ∈ s, w i ≤ C)
    (ha : K ≤ L + ∑ i ∈ s, w i) (hb : L ≤ K/2) :
    K/2 ≤ s.card*C := by
  have ht : ∑ i ∈ s, w i ≤ (s.card : ℝ)*C := by
    simpa using (sum_le_sum hw : ∑ i ∈ s, w i ≤ ∑ _i ∈ s, C)
  linarith

end B33

#print axioms B33.high_row_budget
#print axioms B33.single_high_row
#print axioms B33.retain_representations
