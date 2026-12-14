import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction

/-- A nonsquare semiprime has precisely two ordered prime factorizations. -/
theorem prime_pairs {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hne : p ≠ q) :
    (((p*q).divisorsAntidiagonal.filter fun a => a.1.Prime ∧ a.2.Prime).card) = 2 := by
  have hpos : p*q ≠ 0 := (Nat.mul_pos hp.pos hq.pos).ne'
  have hf : ((p*q).divisorsAntidiagonal.filter fun a => a.1.Prime ∧ a.2.Prime) =
      {(p,q),(q,p)} := by
    ext ⟨a,b⟩
    simp only [mem_filter, Nat.mem_divisorsAntidiagonal, hpos, ne_eq, not_false_eq_true,
      and_true, mem_insert, mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨he,ha,_⟩
      rcases ha.dvd_mul.mp (show a ∣ p*q from ⟨b,he.symm⟩) with h|h
      · have hv := (Nat.prime_dvd_prime_iff_eq ha hp).mp h
        subst a
        exact Or.inl ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩
      · have hv := (Nat.prime_dvd_prime_iff_eq ha hq).mp h
        subst a
        rw [mul_comm p q] at he
        exact Or.inr ⟨rfl,Nat.eq_of_mul_eq_mul_left hq.pos he⟩
    · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
      · exact ⟨rfl,hp,hq⟩
      · exact ⟨mul_comm _ _,hq,hp⟩
  rw [hf]
  simp [hne]

theorem upper_pair {a b c k : ℝ} (hp : 64/100 < a+b+c)
    (hs : k+a+b+c ≤ 1) (ha : 559/1000 < k+a)
    (hb : 559/1000 < k+b) (hc : 559/1000 < k+c) :
    3385/10000 < k ∧ k < 36/100 ∧ 199/1000 < c ∧ c < 242/1000 ∧
    398/1000 < a+b ∧ a+b < 441/1000 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem pair_triple {k t u : ℝ} (hk : 3385/10000 < k) (hu : k < 36/100)
    (ht : t < 441/1000) (hv : 1124/10000 < u) (hw : 3*u ≤ t) :
    45/100 < k+u ∧ k+u < 507/1000 := by
  constructor <;> linarith

theorem pair_budget {p s d y : ℝ} (hp : p ≤ 6025/10000)
    (hs : s ≤ 1109/10000) (hd : d ≤ 243/1000)
    (hy : y ≤ 36/100) (hy' : 338/1000 ≤ y) :
    let e := 3*p/2 + s - 1
    let m := 2*p + s - 1
    e - s/2 ≤ -4/100 ∧ e + (d-m)/4 ≤ -35/10000 ∧
    e + (y/2-m)/4 ≤ -19/1000 ∧ e - y/8 ≤ -27/1000 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem pair_sign (p s t e : ℝ) (h : p+s+t=e) :
    (2:ℝ)/3*s = -(2:ℝ)/3*p + 2/3*(e-t) := by
  linarith

end B33

#print axioms B33.prime_pairs
#print axioms B33.upper_pair
#print axioms B33.pair_triple
#print axioms B33.pair_budget
#print axioms B33.pair_sign
