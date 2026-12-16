import Mathlib

namespace B33
open Finset

theorem rs_no_long {x y : ℝ} (hx : x ≤ 0.573976) (hy : y ≤ 0.21055+0.062501) :
    x+y ≤ 0.847027 := by linarith

theorem rs_group {x y r s b : ℝ} (hx : x ≤ 0.573976) (hy : y = r+s+b)
    (hr : r ≤ 0.373375) (hq : r+s ≤ 0.511475)
    (hb' : b ≤ 0.062501)
    (hs : s ≤ 0.14805 ∨ 0.2006 ≤ s ∧ s ≤ 0.21055)
    (hh : 0.999 ≤ x+y) :
    let u := if s ≤ 0.14805 then s+b else s
    0.051649 ≤ u ∧ u ≤ 0.210551 ∧ x+y-1-u ≤ -0.052648 := by
  dsimp only
  split
  · constructor <;> first | linarith | constructor <;> linarith
  · rcases hs with h | ⟨h, h'⟩
    · contradiction
    constructor <;> first | linarith | constructor <;> linarith

theorem rs_budget {x y u β : ℝ} (hx : x ≤ 0.573976) (hy : y ≤ 0.573976)
    (hu : u ≤ 0.210551) (hb : 0 ≤ β) (ht : β ≤ 1) :
    2*(x+y-1)-y ≤ -0.278072 ∧
    (max x y+y)/2 + 1.5*u - 1 + 7*β/128 + max 0 (β/2-2*u)/4 +
      7*(1-β)/64 ≤ -0.0008225 := by
  constructor
  · linarith
  rcases max_choice (0 : ℝ) (β/2-2*u) with h | h <;> rw [h] <;> linarith [max_le hx hy]

theorem rs_den {D B k : ℕ} (hc : Nat.Coprime k D) :
    D ∣ (D*B) / Nat.gcd k (D*B) := by
  have h := hc.symm.of_dvd_right (Nat.gcd_dvd_left k (D*B))
  apply h.dvd_of_dvd_mul_left
  rw [Nat.mul_div_cancel' (Nat.gcd_dvd_right k (D*B))]
  exact dvd_mul_right _ _

theorem rs_dens {ι κ : Type*} (I : Finset ι) (J : Finset κ) (d : ι → ℕ)
    (e : κ → ℕ) (a : ι → ℂ) (b : κ → ℂ) (c : ℕ → ℂ) :
    (∑ i ∈ I, ∑ j ∈ J, if d i = e j then a i * b j * c (d i) else 0) =
    ∑ r ∈ I.image d, (∑ i ∈ I with d i = r, a i) *
      (∑ j ∈ J with e j = r, b j) * c r := by
  rw [← sum_fiberwise_of_maps_to (fun i hi => mem_image_of_mem d hi)
    (fun i => ∑ j ∈ J, if d i = e j then a i * b j * c (d i) else 0)]
  refine sum_congr rfl fun r _ => ?_
  simp only [sum_mul]
  refine sum_congr rfl fun i hi => ?_
  rw [(mem_filter.mp hi).2, mul_sum, sum_mul, sum_filter]
  simp only [eq_comm]

theorem rs_tail (z d : ℕ) (hz : z ≠ 0) :
    Nat.gcd d z ∣ z ∧ d / Nat.gcd d z ≠ 0 ∨ d = 0 := by
  by_cases hd : d = 0
  · exact Or.inr hd
  exact Or.inl ⟨Nat.gcd_dvd_right _ _,
    (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hd) (Nat.gcd_dvd_left _ _))
      (Nat.gcd_pos_of_pos_right _ (Nat.pos_of_ne_zero hz))).ne'⟩

theorem rs_tail_cost {r d X : ℝ} (hr : 0 < r) (hd : 0 < d) (hx : 0 < X) (h : X ≤ d*r) :
    d/(d*r)^2 ≤ 1/(X*r) := by
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left h (show 0 ≤ d*r by positivity)]

end B33
#print axioms B33.rs_no_long
#print axioms B33.rs_group
#print axioms B33.rs_budget
#print axioms B33.rs_den
#print axioms B33.rs_dens
#print axioms B33.rs_tail
#print axioms B33.rs_tail_cost
