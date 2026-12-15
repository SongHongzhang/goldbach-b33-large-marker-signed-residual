import Mathlib

namespace B33
open Finset
variable {ι : Type*} [DecidableEq ι]

theorem fc_expand (s : Finset ι) (f r v : ι → ℝ) :
    ∏ i ∈ s, (f i - r i * v i) =
      ∑ t ∈ s.powerset, (∏ i ∈ t, f i) * ∏ i ∈ s \ t, -(r i * v i) := by
  simp only [sub_eq_add_neg, Finset.prod_add]

theorem fc_zero (s : Finset ι) (r v : ι → ℝ) (j : ι) (hj : j ∈ s) (hr : r j = 1) :
    ∑ t ∈ s.powerset, (∏ i ∈ t, v i) * ∏ i ∈ s \ t, -(r i * v i) = 0 := by
  rw [← fc_expand]
  exact prod_eq_zero hj (by simp [hr])

theorem fc_remainder (s : Finset ι) (N M b : Finset ι → ℝ)
    (hb : b s = 1) (hzero : ∑ t ∈ s.powerset, M t * b t = 0) :
    (∑ t ∈ s.powerset, N t * b t) - (N s - M s) =
      ∑ t ∈ s.powerset.erase s, (N t - M t) * b t := by
  have h : s ∈ s.powerset := mem_powerset.mpr (by rfl)
  have g := sum_erase_add _ (fun t => (N t - M t) * b t) h
  simp only [sub_mul, sum_sub_distrib, hb, hzero, mul_one, sub_zero] at g
  simp only [sub_mul, sum_sub_distrib]
  linarith

theorem fc_small {a d r s i : ℝ} (ha : a ≤ 0.5785) (hd : d ≤ 0.0625)
    (hr : r ≤ 0.373375) (hs : s ≤ 0.08555) (hi : i ≤ 0.0625) :
    let u := d+s+i
    u ≤ 0.21055 ∧ a+d+r+s+i-1-u ≤ -0.048125 := by
  dsimp
  constructor <;> linarith

theorem fc_x {d i s h : ℝ} (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (hl : 0.1381 < s) (hu : s < 0.14805) (hh : h ≤ 0.15795)
    (hx : 0.05255 < max d i ∨ h ≤ 0.091) (hd0 : 0 ≤ d) :
    h+0.00005 < s+max d i ∧ s+max d i < 0.21055 := by
  have h0 := le_max_left d i
  have h1 := max_le hd hi
  rcases hx with hx|hx <;> constructor <;> linarith

theorem fc_budget {x y h u : ℝ} (hh : h = x+y-1) (hs : y ≤ x)
    (hx : x ≤ 0.641) (ht : h ≤ 0.15795) (hu : u ≤ 0.21055)
    (hc : h+0.00005 ≤ u) (hl : -0.001 ≤ h) :
    h-u ≤ -0.00005 ∧ 2*h-y ≤ -0.201 ∧
    (max x y+y)/2+u-0.8203125 < -0.0307 ∧ 0.358 ≤ y := by
  rw [max_eq_left hs]
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem fc_empty {a b : ℝ} (ha : a ≤ 0.641) (hb : b ≤ 0.21055+0.0625) :
    a+b < 0.915 := by linarith

theorem fc_prime (p : ℕ) (hp : (p : ℝ) ≠ 0) (m : ℕ) :
    (if p ∣ m then (1 : ℝ) else 0)-1/p =
      (if p ∣ m then (p : ℝ)-1 else -1)/p := by
  split <;> field_simp
  ring

end B33
#print axioms B33.fc_expand
#print axioms B33.fc_zero
#print axioms B33.fc_remainder
#print axioms B33.fc_small
#print axioms B33.fc_x
#print axioms B33.fc_budget
#print axioms B33.fc_empty
#print axioms B33.fc_prime
