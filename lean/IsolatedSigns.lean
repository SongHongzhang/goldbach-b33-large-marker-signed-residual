import PrimeBoundary

namespace B33
open Finset ArithmeticFunction

/-- Excluding a short interval for each proper divisor of a isolates a. -/
theorem isolate_strip {a k U R : ℕ} (ha : U < 2*a)
    (gap : ∀ d, d ∣ a → d ≠ a → ∀ j, j ∣ k → d*j ≤ U → R*(d*j) ≤ U)
    {e : ℕ} (he : e ∣ a*k) (hu : e ≤ U) (hr : U < R*e) : e = a := by
  obtain ⟨d,j,hd,hj,rfl⟩ := exists_dvd_and_dvd_of_dvd_mul he
  have hda : d = a := by
    by_contra h
    exact hr.not_ge (gap d hd h j hj hu)
  subst d
  have hj₁ : j ≠ 0 := by
    intro h
    simp [h] at hr
  have hj₂ : j < 2 := by
    by_contra! h
    have he' := Nat.mul_le_mul_left a h
    omega
  rw [show j = 1 by omega, mul_one]

theorem isolated_sign {a k U R r : ℕ} (ha : U < 2*a) (hau : a ≤ U) (hk : 0 < k)
    (gap : ∀ d, d ∣ a → d ≠ a → ∀ j, j ∣ k → d*j ≤ U → R*(d*j) ≤ U)
    (hp : r.Prime) (hr : r ≤ R) (hd : r ∣ k) (hn : ¬r ∣ a) :
    (∑ d ∈ (a*k).divisors.filter (fun d => d ≤ U), moebius d) = moebius a := by
  rw [prime_boundary hp (dvd_mul_of_dvd_right hd a)]
  have hset : (a*k).divisors.filter (fun e => e ≤ U ∧ ¬r ∣ e ∧ U < r*e) = {a} := by
    ext e
    rw [mem_filter,mem_singleton]
    constructor
    · rintro ⟨he,h,_,hlt⟩
      exact isolate_strip ha gap (Nat.mem_divisors.mp he).1 h
        (hlt.trans_le (Nat.mul_le_mul_right _ hr))
    · rintro rfl
      exact ⟨Nat.mem_divisors.mpr ⟨dvd_mul_right _ _, (Nat.mul_pos (by omega) hk).ne'⟩,
        hau,hn,ha.trans_le (Nat.mul_le_mul_right _ hp.two_le)⟩
  rw [hset, sum_singleton]

theorem both_avoid {ι : Type*} [DecidableEq ι] (s t u : Finset ι) :
    s.card ≤ (s \ (t ∪ u)).card + t.card + u.card := by
  have h := card_union_le t u
  have h' := card_le_card (show s ⊆ (s \ (t ∪ u)) ∪ (t ∪ u) by
    intro i hi
    by_cases hi' : i ∈ t ∪ u
    · exact mem_union_right _ hi'
    · exact mem_union_left _ (mem_sdiff.mpr ⟨hi,hi'⟩))
  have h'' := card_union_le (s \ (t ∪ u)) (t ∪ u)
  omega

end B33

#print axioms B33.isolate_strip
#print axioms B33.isolated_sign
#print axioms B33.both_avoid
