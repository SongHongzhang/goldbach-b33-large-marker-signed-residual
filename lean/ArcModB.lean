import Mathlib

namespace B33

theorem btwoarc_positive {ι : Type*} (s : Finset ι) (j : ι) (hj : j ∈ s)
    (w a : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (ha : ∀ i ∈ s, 0 ≤ a i)
    (one : w j = 1) : a j ≤ ∑ i ∈ s, w i * a i := by
  simpa only [one, one_mul] using Finset.single_le_sum
    (f := fun i => w i * a i) (fun i hi => mul_nonneg (hw i hi) (ha i hi)) hj

theorem btwoarc_envelope {ι : Type*} (s : Finset ι) (w a : ι → ℝ) (m : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (ha : ∀ i ∈ s, a i ≤ m) :
    ∑ i ∈ s, w i * a i ≤ (∑ i ∈ s, w i) * m := by
  rw [Finset.sum_mul]
  exact Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (ha i hi) (hw i hi)

theorem btwoarc_crt (q m : ℕ) (hq : q.Coprime m) (b c : ℕ) :
    ∃ t : ℕ, t ≡ c*b [MOD q] ∧ t ≡ b [MOD m] := by
  exact ⟨_, (Nat.chineseRemainder hq (c*b) b).property⟩

theorem btwoarc_shift (d z m : ℤ) (h : 2*d = z + m) :
    Even z ↔ Even m := by
  simp only [Int.even_iff]
  omega

theorem btwoarc_range (s x a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hs : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let p := 2*s-x-8*a-6*c-2*g
    2*p+2*(1/4-x) < -115 ∧ (1:ℝ)/4-34/100 = -9/100 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.btwoarc_positive
#print axioms B33.btwoarc_envelope
#print axioms B33.btwoarc_crt
#print axioms B33.btwoarc_shift
#print axioms B33.btwoarc_range
