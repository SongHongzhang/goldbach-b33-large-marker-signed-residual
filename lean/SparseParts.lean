import Mathlib

namespace B33

theorem sparse_order {X Y k : ℝ} (hx : 0 ≤ X) (hk : 0 < k)
    (hky : k ≤ Y) (hyx : Y ≤ X) (a : ℕ) :
    X^3 * Y^3 ≤ X^(6+a) / k^a := by
  rw [le_div_iff₀ (by positivity : 0 < k^a)]
  calc
    _ ≤ X^3 * X^3 * X^a := by
      have h := hk.trans_le hky
      gcongr
      exact hky.trans hyx
    _ = _ := by rw [pow_add]; ring

theorem two_sieve_reserve {u v : ℝ} (hu : u < 0.4618) (hv : v < 1/7) :
    u + 0.5382 < 1 ∧ 2*u < 1 ∧ v + 3*u/2 < 1 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sparse_exponents {a b : ℝ} (ha : a < 0.015) (hb : b < 0.015) :
    2-2+(-1+a)+(1-0.015) < 0 ∧ -1+a+1/2 < 0 ∧
    2-3+(-1+a)+b < 0 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sparse_cofactor {p s U D n m : ℕ} (hm : m = s*p) (hp : p*D ≤ n)
    (hl : n*U < m*D) : U < s := by
  by_contra! h
  rw [hm, mul_assoc] at hl
  exact (not_lt_of_ge ((Nat.mul_le_mul h hp).trans_eq (Nat.mul_comm U n))) hl

theorem sieve_distinct {R : Type*} [CommRing R] {w q n x y : R}
    (h : x*w+y*q=n) (hn : n ≠ 0) (hw : w = 0) : q ≠ 0 := by
  intro hq
  simp [hw, hq] at h
  exact hn h.symm

#print axioms sparse_order
#print axioms two_sieve_reserve
#print axioms sparse_exponents
#print axioms sparse_cofactor
#print axioms sieve_distinct
end B33
