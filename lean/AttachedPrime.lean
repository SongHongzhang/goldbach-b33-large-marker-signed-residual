import Mathlib

namespace B33

/-- Bounds in the block calculation. The first two inequalities specify
    that these marker pairs are outside the earlier region. -/
theorem attached_budget {p q r d j : ℝ}
    (hp : 0.4845 ≤ p) (hp' : p ≤ 0.485)
    (hq : 0.483 ≤ q) (hq' : q ≤ 0.484)
    (hr : 0.017 ≤ r) (hr' : r ≤ 0.018)
    (hd : d+r ≤ 1/16) (hj : j ≤ 1/16) :
    let x := p+r
    let h := x+q+d+j-1
    27/16 < p+5/2*q ∧ 59/128 < q ∧
    h-d-j ≤ -0.013 ∧ 2*h-q ≤ -0.296 ∧
    2*h+q/2+j-x ≤ -0.0085 ∧ 1 < 1/16 + q + 59/128 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem attached_unique {p q a b : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hb : 0 < b) (hlt : b < p) (he : p*a = q*b) :
    p = q ∧ a = b := by
  have hd : p ∣ q*b := he ▸ dvd_mul_right p a
  have hpq := (hp.dvd_mul.mp hd).resolve_right
    (fun h => hlt.not_ge (Nat.le_of_dvd hb h))
  obtain rfl := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩

/-- A large divisor already present leaves no room for another marker. -/
theorem no_extra_marker {m a p q : ℕ} (hm : 0 < m) (hp : p.Prime) (hq : q.Prime)
    (ha : a ∣ m) (hpa : p ∣ m) (hqa : q ∣ m)
    (hap : a < p) (haq : a < q) (h : m < a*p*q) : p = q := by
  have ha' := Nat.pos_of_dvd_of_pos ha hm
  have h₁ := hp.coprime_iff_not_dvd.mpr (show ¬p ∣ a from
    fun hd => hap.not_ge (Nat.le_of_dvd ha' hd))
  have h₂ := hq.coprime_iff_not_dvd.mpr (show ¬q ∣ a from
    fun hd => haq.not_ge (Nat.le_of_dvd ha' hd))
  by_contra hn
  have h₃ := hq.coprime_iff_not_dvd.mpr
    (mt (Nat.prime_dvd_prime_iff_eq hq hp).mp (Ne.symm hn))
  exact h.not_ge (Nat.le_of_dvd hm ((h₂.mul_right h₃).symm.mul_dvd_of_dvd_of_dvd
    (h₁.symm.mul_dvd_of_dvd_of_dvd ha hpa) hqa))

open Finset

theorem deficient_rows {ι : Type*} (s : Finset ι) (M B T : ι → ℝ)
    (hb : ∀ i ∈ s, 0 ≤ B i) :
    (∑ i ∈ s.filter (fun i => T i - B i < M i / 2), M i) ≤
      2 * ∑ i ∈ s, (|T i - M i| + B i) := by
  rw [mul_sum]
  calc
    _ ≤ ∑ i ∈ s.filter (fun i => T i - B i < M i / 2),
        2*(|T i - M i| + B i) := by
      refine sum_le_sum fun i hi => ?_
      linarith [(mem_filter.mp hi).2, neg_le_abs (T i - M i)]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun i hi _ =>
      mul_nonneg (by norm_num) (add_nonneg (abs_nonneg _) (hb i hi)))

end B33

#print axioms B33.attached_budget
#print axioms B33.attached_unique
#print axioms B33.no_extra_marker
#print axioms B33.deficient_rows
