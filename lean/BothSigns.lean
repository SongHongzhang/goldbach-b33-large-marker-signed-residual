import Mathlib

namespace B33
open Finset ArithmeticFunction

/-- The two visible prime divisors fit under the cutoff separately. -/
theorem three_visible {r s t u : ℕ} (hr : r.Prime) (hs : s.Prime) (ht : t.Prime)
    (hrs : r < s) (hsu : s ≤ u) (hu : u < r*s) (hut : u < t) :
    (r*s*t).divisors.filter (fun d => d ≤ u) = {1,r,s} := by
  have hpos : 0 < r*s*t := Nat.mul_pos (Nat.mul_pos hr.pos hs.pos) ht.pos
  have hr1 := hr.one_lt
  ext d
  simp only [mem_filter, Nat.mem_divisors, hpos.ne', ne_eq, not_false_eq_true, and_true,
    mem_insert, mem_singleton]
  constructor
  · rintro ⟨hd, hdu⟩
    have hd0 := Nat.pos_of_dvd_of_pos hd hpos
    have hdt := (ht.coprime_iff_not_dvd.mpr
      (fun h => (show d < t by omega).not_ge (Nat.le_of_dvd hd0 h))).symm
    have h : d ∣ r*s := hdt.dvd_of_dvd_mul_right hd
    by_cases hrd : r ∣ d
    · obtain ⟨c,rfl⟩ := hrd
      rcases (Nat.dvd_prime hs).mp (Nat.dvd_of_mul_dvd_mul_left hr.pos h) with h1|h1
      · simp [h1]
      · subst c
        omega
    · have hds := (hr.coprime_iff_not_dvd.mpr hrd).symm.dvd_of_dvd_mul_left h
      rcases (Nat.dvd_prime hs).mp hds with h1|h1 <;> simp [h1]
  · rintro (rfl|rfl|rfl)
    · exact ⟨one_dvd _, by omega⟩
    · exact ⟨dvd_mul_of_dvd_left (dvd_mul_right _ _) _, by omega⟩
    · exact ⟨dvd_mul_of_dvd_left (dvd_mul_left _ _) _, hsu⟩

theorem negative_truncation {r s t u : ℕ} (hr : r.Prime) (hs : s.Prime) (ht : t.Prime)
    (hrs : r < s) (hsu : s ≤ u) (hu : u < r*s) (hut : u < t) :
    (∑ d ∈ (r*s*t).divisors.filter (fun d => d ≤ u), (moebius d : ℝ)) = -1 := by
  rw [three_visible hr hs ht hrs hsu hu hut]
  simp [hrs.ne, Ne.symm hr.ne_one, Ne.symm hs.ne_one,
    moebius_apply_prime hr, moebius_apply_prime hs]

/-- An L² error and an L¹ tail can be controlled together. -/
theorem exceptional_union {ι : Type*} (S : Finset ι) (e f : ι → ℝ) {z : ℝ} (hz : 0 < z) :
    ((S.filter fun i => 2*z ≤ |e i + f i|).card : ℝ) * z^2 ≤
      (∑ i ∈ S, e i ^ 2) + z * ∑ i ∈ S, |f i| := by
  let T := S.filter fun i => 2*z ≤ |e i + f i|
  calc
    _ = ∑ _i ∈ T, z^2 := by simp [T]
    _ ≤ ∑ i ∈ T, (e i^2 + z * |f i|) := by
      apply sum_le_sum
      intro i hi
      have h := (mem_filter.mp hi).2.trans (abs_add_le (e i) (f i))
      rcases le_total z |f i| with hf | hf
      · nlinarith [sq_nonneg (e i)]
      · have he : z ≤ |e i| := by linarith
        nlinarith [sq_abs (e i), mul_nonneg hz.le (abs_nonneg (f i))]
    _ ≤ ∑ i ∈ S, (e i^2 + z * |f i|) := by
      exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
        (fun i _ _ => add_nonneg (sq_nonneg _) (mul_nonneg hz.le (abs_nonneg _)))
    _ = _ := by rw [sum_add_distrib, mul_sum]

end B33

#print axioms B33.three_visible
#print axioms B33.negative_truncation
#print axioms B33.exceptional_union
