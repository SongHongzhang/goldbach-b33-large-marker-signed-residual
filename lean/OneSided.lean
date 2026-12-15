import Mathlib

namespace B33
open Finset

theorem os_lengths {a t s i : ℝ}
    (ha : a ≤ 0.6265) (hy : t+s ≤ 0.511475) (hi : i ≤ 0.0625)
    (hj : 0.05255 ≤ i)
    (hs : (0.1381 ≤ s ∧ s ≤ 0.14805) ∨ (0.2006 ≤ s ∧ s ≤ 0.21055)) :
    let u := if s ≤ 0.14805 then s+i else s
    0.19065 ≤ u ∧ u ≤ 0.21055 ∧ a+(t+s+i)-1-u ≤ -0.000125 ∧
    2*(a+(t+s+i)-1)-(t+s+i) ≤ -0.173025 := by
  dsimp
  split <;> rcases hs with ⟨_, _⟩ | ⟨_, _⟩ <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem os_dvd {M d q z h : ℤ} (hd : d ∣ M) (hq : M ∣ q*h) (hz : d ∣ z-h) :
    d ∣ q*z := by
  simpa [mul_sub] using dvd_add (dvd_mul_of_dvd_right hz q) (hd.trans hq)

theorem os_large {a y u b : ℝ} (ha : a ≤ 0.6265) (hy : y ≤ 0.573975)
    (hu : u ≤ 0.21055) (hb : 1/2 ≤ b) (ht : b ≤ 1) :
    (max a y+y)/2 + 1.5*u - 1 + 7*b/128 + max 0 (b/2-2*u)/4 +
      7*(1-b)/64 ≤ -0.00190625 := by
  have hm : max a y ≤ 0.6265 := max_le ha (by linarith)
  rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

theorem os_all {a y u b : ℝ} (ha : a ≤ 0.5755) (hy : y ≤ 0.573975)
    (hu : u ≤ 0.21055) (hb : 0 ≤ b) (ht : b ≤ 1) :
    (max a y+y)/2 + 1.5*u - 1 + 7*b/128 + max 0 (b/2-2*u)/4 +
      7*(1-b)/64 ≤ -0.0000625 := by
  have hm : max a y ≤ 0.5755 := max_le ha (by linarith)
  rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

theorem os_count (Z q d : ℕ) (hq : 0 < q) (hd : 0 < d) :
    ((Icc 1 Z).filter (fun z => d ∣ q*z)).card * d ≤ q*Z := by
  let s := (Icc 1 Z).filter (fun z => d ∣ q*z)
  have h : s.card ≤ (Icc 1 (q*Z/d)).card := by
    apply card_le_card_of_injOn (fun z => q*z/d)
    · intro z hz
      obtain ⟨hz', he⟩ := mem_filter.mp hz
      apply mem_Icc.mpr
      exact ⟨Nat.div_pos (Nat.le_of_dvd (Nat.mul_pos hq (mem_Icc.mp hz').1) he) hd,
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (mem_Icc.mp hz').2)⟩
    · intro i hi j hj hij
      have h' := congrArg (fun k => d*k) hij
      change d*(q*i/d) = d*(q*j/d) at h'
      rw [Nat.mul_div_cancel' (mem_filter.mp hi).2, Nat.mul_div_cancel' (mem_filter.mp hj).2] at h'
      exact Nat.eq_of_mul_eq_mul_left hq h'
  rw [Nat.card_Icc, Nat.add_sub_cancel] at h
  exact (Nat.le_div_iff_mul_le hd).mp h

theorem os_kernel (Z q : ℕ) (s : Finset ℕ) (hq : 0 < q) (hs : ∀ d ∈ s, 0 < d) :
    (∑ z ∈ Icc 1 Z, ∑ d ∈ s, if d ∣ q*z then d else 0) ≤ s.card * (q*Z) := by
  rw [sum_comm, ← smul_eq_mul, ← sum_const]
  refine sum_le_sum fun d hd => ?_
  rw [← sum_filter, sum_const, smul_eq_mul]
  exact os_count Z q d hq (hs d hd)

end B33

#print axioms B33.os_lengths
#print axioms B33.os_dvd
#print axioms B33.os_large
#print axioms B33.os_all
#print axioms B33.os_count
#print axioms B33.os_kernel
