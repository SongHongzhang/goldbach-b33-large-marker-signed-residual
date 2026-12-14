import Mathlib

namespace B33

/-- An interior point on one side determines a unique positive cofactor
    on the other side exactly in the prescribed residue class. -/
theorem poisson_class {u v i z k : ℕ} (hv : 0 < v)
    (hi : u * i ≡ 1 [MOD v]) (hk : u * k < z) :
    (∃! l : ℕ, 0 < l ∧ u * k + v * l = z) ↔ k ≡ i * z [MOD v] := by
  have he : u * (i * z) ≡ z [MOD v] := by
    rw [← mul_assoc]
    simpa using hi.mul_right z
  constructor
  · rintro ⟨l, ⟨_, hl⟩, _⟩
    have hm : u * k ≡ z [MOD v] :=
      (Nat.modEq_iff_exists_eq_add hk.le).mpr ⟨l, hl.symm⟩
    exact (hm.trans he.symm).cancel_left_of_coprime
      (Nat.coprime_of_mul_modEq_one i hi).symm
  · intro h
    obtain ⟨l, hl⟩ := (Nat.modEq_iff_exists_eq_add hk.le).mp ((h.mul_left u).trans he)
    refine ⟨l, ⟨?_, hl.symm⟩, ?_⟩
    · by_contra! h0
      simp [Nat.eq_zero_of_le_zero h0] at hl
      omega
    · intro j hj
      exact Nat.eq_of_mul_eq_mul_left hv (Nat.add_left_cancel (hj.2.trans hl))

/-- The two exponents in Theorem 1 for the initial rectangle. -/
theorem symmetric_budget {s t : ℝ} (hs : s ≤ 439/1000 + 1/16)
    (ht : t ≤ 462/1000 + 1/16) :
    3/20 + 7/10*(s+t) + max s t/4 ≤ 999325/1000000 ∧
    7/8*(s+t) + max s t/8 ≤ 9633125/10000000 := by
  have h : max s t ≤ 462/1000 + 1/16 := max_le (by linarith) ht
  constructor <;> linarith

/-- The four exponents before symmetrization, including the common loss.
    m, v and l are log-base-n lengths. h is the untruncated dual exponent. -/
theorem asymmetric_budget {s t γ η δ l : ℝ}
    (hst : s ≤ t) (hg : 0 ≤ γ) (hd : 0 < δ) (hd' : δ ≤ 1/10)
    (he' : 500*η ≤ δ)
    (h₃ : 16*t + 11*s ≤ 14 - δ) (h₄ : 13*t + 20*s ≤ 17 - δ)
    (hl : l ≤ s+t-1-γ+2*η) :
    let m := t-γ
    let v := s-γ
    let h := s+t-1-γ
    let b := -h + (l+m+v)/2 + 6*η
    let c := 1 - δ/40
    b + l/2 + m/2 + 3*v/8 ≤ c ∧
    b + l/2 + 7*v/8 ≤ c ∧
    b + l/5 + 3*m/5 + 7*v/20 ≤ c ∧
    b + 7*l/20 + 3*m/10 + 13*v/20 ≤ c := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem expanded_box {s t : ℝ} (hs : s ≤ 444/1000 + 1/16)
    (ht : t ≤ 462/1000 + 1/16) :
    16*t + 11*s ≤ 14 - 1/50 ∧ 13*t + 20*s ≤ 17 - 1/50 := by
  constructor <;> linarith

end B33

#print axioms B33.poisson_class
#print axioms B33.symmetric_budget
#print axioms B33.asymmetric_budget
#print axioms B33.expanded_box
