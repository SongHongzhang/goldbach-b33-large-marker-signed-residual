import Mathlib

namespace B33

open Finset

theorem fa_mixed (p q a b : ℝ) :
    (p-a)*(q-b) - (p-a)*(0-b) - (0-a)*(q-b) + (0-a)*(0-b) = p*q := by ring

theorem fa_affine {ι : Type*} (s : Finset ι) (w a b : ι → ℝ)
    (hw : ∑ i ∈ s, w i = 1) (p q : ℝ) :
    (∑ i ∈ s, w i * ((p-a i)*(q-b i))) -
    (∑ i ∈ s, w i * ((p-a i)*(0-b i))) -
    (∑ i ∈ s, w i * ((0-a i)*(q-b i))) +
    (∑ i ∈ s, w i * ((0-a i)*(0-b i))) = p*q := by
  simp only [← sum_sub_distrib, ← sum_add_distrib]
  calc
    _ = ∑ i ∈ s, w i * (p*q) := sum_congr rfl (fun i _ => by ring)
    _ = p*q := by rw [← sum_mul, hw, one_mul]

theorem fa_large {a b c d r : ℝ} (h : r ≤ a-b-c+d) :
    r/4 ≤ |a| ∨ r/4 ≤ |b| ∨ r/4 ≤ |c| ∨ r/4 ≤ |d| := by
  by_contra! h1
  linarith [le_abs_self a, neg_le_abs b, neg_le_abs c, le_abs_self d]

theorem fa_cell {u v M : ℝ} (hu : |u| = M) (hv : |u-v| ≤ M/2) :
    M/2 ≤ |v| := by
  have h := abs_add_le (u-v) v
  rw [sub_add_cancel, hu] at h
  linarith

theorem fa_split (x : ℝ) : max x 0 + max (-x) 0 = |x| ∧
    max x 0 - max (-x) 0 = x := by
  rcases le_total 0 x with h|h
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), abs_of_nonneg h]
    simp
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), abs_of_nonpos h]
    simp

theorem fa_mass {p m d e c : ℝ} (h : c ≤ p+m) (he : |p-m-d| ≤ e) :
    c-e ≤ 2*m+d ∧ c-e ≤ 2*p-d := by
  obtain ⟨h1,h2⟩ := abs_le.mp he
  constructor <;> linarith

theorem fa_both {p m d e c : ℝ} (h : c ≤ p+m) (he : |p-m-d| ≤ e)
    (hd : |d| ≤ e) (hc : 4*e ≤ c) : c/4 ≤ p ∧ c/4 ≤ m := by
  obtain ⟨h1,h2⟩ := abs_le.mp hd
  obtain ⟨u,v⟩ := fa_mass h he
  constructor <;> linarith

theorem fa_unique {p q t b u v : ℝ} (hp : 0.5383 < p ∧ p < 0.5402)
    (hq : 0.5298 < q ∧ q < 0.5322) (ht : 0.459 < t ∧ t < 0.462)
    (hb : 0.467 < b ∧ b < 0.471) (hu : 0.261 < u ∧ u < 0.2761)
    (hv : 0.261 < v ∧ v < 0.2761) :
    q < p ∧ p+q < 1.0855 ∧ t < 0.507 ∧ b < 0.507 ∧
    0.5785 < t+u ∧ 0.5785 < b+v := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.fa_mixed
#print axioms B33.fa_affine
#print axioms B33.fa_large
#print axioms B33.fa_cell
#print axioms B33.fa_split
#print axioms B33.fa_mass
#print axioms B33.fa_both
#print axioms B33.fa_unique
