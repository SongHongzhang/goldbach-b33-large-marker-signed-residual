import Mathlib

namespace B33
open Finset

theorem se_lengths {s d : ℝ} (hd : 0.05255 ≤ d) (hu : d ≤ 0.0625)
    (hs : (0.1381 ≤ s ∧ s ≤ 0.14805) ∨ (0.2006 ≤ s ∧ s ≤ 0.21055)) :
    let u := if s ≤ 0.14805 then s+d else s
    0.19065 ≤ u ∧ u ≤ 0.21055 := by
  dsimp only
  rcases hs with h | h <;> split <;> constructor <;> linarith

theorem se_budget {x y u β : ℝ} (hx : x ≤ 0.573975) (hy : y ≤ 0.573975)
    (hl : 0.19065 ≤ u) (hu : u ≤ 0.21055) (hb : 0 ≤ β) (ht : β ≤ 1) :
    x+y-1-u ≤ -0.0427 ∧ 2*(x+y-1)-y ≤ -0.278075 ∧
    (max x y+y)/2 + 1.5*u - 1 + 7*β/128 + max 0 (β/2-2*u)/4 +
      7*(1-β)/64 ≤ -0.000825 := by
  refine ⟨by linarith, by linarith, ?_⟩
  rcases max_choice (0 : ℝ) (β/2-2*u) with h | h <;> rw [h] <;> linarith [max_le hx hy]

theorem se_short {r q j : ℕ} (h : Nat.Coprime r q) : r ∣ q*j ↔ r ∣ j :=
  ⟨fun t => h.dvd_of_dvd_mul_left t, fun t => dvd_mul_of_dvd_right t _⟩

theorem se_window {n j m : ℤ} :
    (0 < m ∧ m < n ∧ 0 < m ∧ m < j) ↔ 0 < m ∧ m < min n j := by omega

theorem se_gram {ι κ : Type*} (I : Finset ι) (S : Finset κ)
    (c : ι → ℝ) (T : ι → κ → ℝ) {B : ℝ}
    (hc : ∀ i ∈ I, 0 ≤ c i)
    (ht : ∀ i ∈ I, ∑ n ∈ S, (T i n)^2 ≤ B) :
    ∑ n ∈ S, (∑ i ∈ I, c i * T i n)^2 ≤ (∑ i ∈ I, c i)^2 * B := by
  have h (n : κ) : (∑ i ∈ I, c i * T i n)^2 ≤
      (∑ i ∈ I, c i) * ∑ i ∈ I, c i * (T i n)^2 := by
    have h1 := sum_mul_sq_le_sq_mul_sq I (fun i => Real.sqrt (c i))
      (fun i => Real.sqrt (c i) * T i n)
    have e : ∑ i ∈ I, Real.sqrt (c i) ^ 2 = ∑ i ∈ I, c i :=
      sum_congr rfl fun i hi => Real.sq_sqrt (hc i hi)
    simp_rw [← mul_assoc, ← sq, mul_pow] at h1
    rw [e] at h1
    convert h1 using 2 <;> apply sum_congr rfl <;>
      intro i hi <;> rw [Real.sq_sqrt (hc i hi)]
  refine (sum_le_sum (fun n _ => h n)).trans ?_
  rw [← mul_sum, sum_comm, sq, mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (sum_nonneg hc)
  rw [sum_mul]
  exact sum_le_sum fun i hi => by
    rw [← mul_sum]
    exact mul_le_mul_of_nonneg_left (ht i hi) (hc i hi)

theorem se_count {ι : Type*} (S : Finset ι) (f : ι → ℝ) {a B E : ℝ}
    (ha : 0 < a) (he : E ≤ a/2) (hf : ∀ i ∈ S, a ≤ f i ^ 2)
    (h : ∑ i ∈ S, f i ^ 2 ≤ B + S.card*E) :
    (S.card : ℝ) ≤ 2*B/a := by
  have hh := (sum_le_sum hf).trans h
  rw [sum_const, nsmul_eq_mul] at hh
  rw [le_div_iff₀ ha]
  nlinarith [show 0 ≤ (S.card : ℝ) by positivity]

end B33
#print axioms B33.se_lengths
#print axioms B33.se_budget
#print axioms B33.se_short
#print axioms B33.se_window
#print axioms B33.se_gram
#print axioms B33.se_count
