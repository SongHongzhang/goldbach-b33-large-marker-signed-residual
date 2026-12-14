import RamSquare

namespace B33
open Finset
noncomputable section

/-- The bilinear version permits different cutoffs on the two sides. -/
theorem ram_bilinear (n D : ℕ) (u v : ℕ → ℝ) :
    (∑ r ∈ Icc 1 D, ram n r * ((∑ d ∈ Icc 1 D, if r ∣ d then u d else 0) *
        (∑ e ∈ Icc 1 D, if r ∣ e then v e else 0))) =
      ∑ d ∈ Icc 1 D, ∑ e ∈ Icc 1 D, mass n (d.gcd e) * (u d * v e) := by
  simp only [sum_mul_sum]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun d hd => ?_
  rw [sum_comm]
  exact sum_congr rfl fun e _ => ram_pair n D d e hd _ _

/-- For r coprime to all markers, transferring harmonic mass separately
    at each cofactor preserves every r-divisibility condition. -/
theorem balance_class (r : ℕ) (ds : Finset ℕ) (old new : ℕ → Finset ℕ)
    (w : ℕ → ℝ) (c : ℕ → ℝ)
    (ho : ∀ d ∈ ds, ∀ q ∈ old d, r.Coprime q)
    (hn : ∀ d ∈ ds, ∀ q ∈ new d, r.Coprime q)
    (hp : ∀ d ∈ ds, (∑ q ∈ new d, w q) ≠ 0) :
    ∑ d ∈ ds, c d *
      ((∑ q ∈ old d, if r ∣ q*d then w q else 0) -
      ((∑ q ∈ old d, w q) / ∑ q ∈ new d, w q) *
      ∑ q ∈ new d, if r ∣ q*d then w q else 0) = 0 := by
  refine sum_eq_zero fun d hd => ?_
  have h (s : Finset ℕ) (hs : ∀ q ∈ s, r.Coprime q) :
      (∑ q ∈ s, if r ∣ q*d then w q else 0) =
      if r ∣ d then ∑ q ∈ s, w q else 0 := by
    by_cases hr : r ∣ d
    · rw [ite_eq_left hr]
      exact sum_congr rfl fun q hq => ite_eq_left ((hs q hq).dvd_mul_left.mpr hr)
    · rw [ite_eq_right hr]
      exact sum_eq_zero fun q hq => ite_eq_right (mt (hs q hq).dvd_mul_left.mp hr)
  rw [h _ (ho d hd), h _ (hn d hd)]
  split_ifs
  · rw [div_mul_cancel₀ _ (hp d hd), sub_self, mul_zero]
  · simp

/-- Restoring the mixed terms requires subtracting the deleted pair. -/
theorem restore_overlap {ι : Type*} (s : Finset ι) (a b u v : ι → ℝ) :
    (∑ i ∈ s, a i * b i) =
    (∑ i ∈ s, (a i-u i)*(b i-v i)) + (∑ i ∈ s, a i*v i) +
    (∑ i ∈ s, u i*b i) - ∑ i ∈ s, u i*v i := by
  simp only [← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun i _ => by ring

end
end B33

#print axioms B33.ram_bilinear
#print axioms B33.balance_class
#print axioms B33.restore_overlap
