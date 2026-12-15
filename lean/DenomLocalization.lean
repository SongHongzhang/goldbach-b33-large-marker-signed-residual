import Mathlib

namespace B33
open Finset

theorem dl_switch (s : Finset ℕ) (μ c : ℕ → ℝ) :
    (∑ a ∈ s, μ a * (∑ d ∈ s, if d ∣ a then c d else 0)) =
      ∑ d ∈ s, c d * ∑ a ∈ s, if d ∣ a then μ a else 0 := by
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun d _ => sum_congr rfl fun a _ => ?_
  split <;> ring

theorem dl_prime {p d k u : ℕ} (hp : p.Prime) (h0 : 0 < k) (hk : k ≤ u) (hu : u < p) :
    k.Coprime (p*d) ↔ k.Coprime d := by
  have h : k.Coprime p := (hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt
    h0 (lt_of_le_of_lt hk hu))).symm
  rw [Nat.coprime_mul_iff_right, and_iff_right h]

theorem dl_rankin {ι : Type*} (s : Finset ι) (f t : ι → ℝ) (r : ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) (ht : ∀ i ∈ s, r ≤ t i) :
    r * ∑ i ∈ s, f i ≤ ∑ i ∈ s, t i * f i := by
  rw [mul_sum]
  exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (ht i hi) (hf i hi)

theorem dl_abs {p m : ℕ} (hp : 1 ≤ p) :
    |if p ∣ m then (p : ℝ)-1 else -1| ≤ if p ∣ m then (p : ℝ) else 1 := by
  have h : (1 : ℝ) ≤ p := by exact_mod_cast hp
  split
  · rw [abs_of_nonneg (by linarith)]
    linarith
  · norm_num

theorem dl_overlap {r s g n m : ℕ} (hr : r ∣ g) (hs : s ∣ g)
    (hm : r ∣ m) (hn : s ∣ n-m) (hle : m ≤ n) :
    Nat.lcm r s ∣ g ∧ Nat.gcd r s ∣ Nat.gcd g n := by
  have h1 := (Nat.gcd_dvd_left r s).trans hm
  have h2 := (Nat.gcd_dvd_right r s).trans hn
  refine ⟨Nat.lcm_dvd hr hs, Nat.dvd_gcd ((Nat.gcd_dvd_left r s).trans hr) ?_⟩
  simpa [Nat.add_sub_of_le hle] using dvd_add h1 h2

theorem dl_budget (d e p q u : ℝ) (hd : 0 ≤ u-d) (he : 0 ≤ u-e)
    (b : ℝ) (hd' : u-d ≤ b) (he' : u-e ≤ b) :
    0 ≤ (p+q+2*u)-((p+d)+(q+e)) ∧
    (p+q+2*u)-((p+d)+(q+e)) ≤ 2*b := by constructor <;> linarith

end B33
#print axioms B33.dl_switch
#print axioms B33.dl_prime
#print axioms B33.dl_rankin
#print axioms B33.dl_abs
#print axioms B33.dl_overlap
#print axioms B33.dl_budget
