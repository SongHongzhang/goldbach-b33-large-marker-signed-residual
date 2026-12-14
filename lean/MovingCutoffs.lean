import Mathlib

namespace B33
open Finset

/-- A row is present throughout a block exactly when both endpoints qualify. -/
theorem row_interval {m a d p : ℕ} {u b c x : ℕ → ℕ}
    (hu : Monotone u) (hb : Monotone b) (hc : Monotone c) (hx : Monotone x)
    (l r : ℕ) (hlr : l ≤ r) :
    (∀ n, l ≤ n → n ≤ r → m ≤ n ∧ b n < a ∧ a ≤ c n ∧ d ≤ u n ∧ x n < p) ↔
      m ≤ l ∧ b r < a ∧ a ≤ c l ∧ d ≤ u l ∧ x r < p := by
  constructor
  · intro h
    obtain ⟨hm, _, ha, hd, _⟩ := h l le_rfl hlr
    obtain ⟨_, hb', _, _, hp⟩ := h r hlr le_rfl
    exact ⟨hm, hb', ha, hd, hp⟩
  · rintro ⟨hm, hb', ha, hd, hp⟩ n hl hr
    exact ⟨hm.trans hl, (hb hr).trans_lt hb', ha.trans (hc hl),
      hd.trans (hu hl), (hx hr).trans_lt hp⟩

/-- A moving sum of squares only needs one difference per edge. -/
theorem telescope_squares (a : ℕ → ℂ) (t : ℕ) :
    a t ^ 2 = a 0 ^ 2 + ∑ j ∈ range t, (a (j+1) - a j) * (a (j+1) + a j) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [sum_range_succ, ← add_assoc, ← ih]
    ring

/-- A finite square-sum bound for frequency-dependent choices of pieces. -/
theorem selected_bessel {ι κ : Type*} (S : Finset ι) (T : Finset κ)
    (pieces : ι → Finset κ) (f : ι → κ → ℂ) (E : κ → ℝ) (M : ℕ)
    (hs : ∀ i ∈ S, pieces i ⊆ T) (hm : ∀ i ∈ S, (pieces i).card ≤ M)
    (he : ∀ j ∈ T, ∑ i ∈ S, ‖f i j‖^2 ≤ E j) :
    ∑ i ∈ S, ‖∑ j ∈ pieces i, f i j‖^2 ≤ (M : ℝ) * ∑ j ∈ T, E j := by
  calc
    _ ≤ ∑ i ∈ S, (M : ℝ) * ∑ j ∈ T, ‖f i j‖^2 := by
      refine sum_le_sum fun i hi => ?_
      have h := norm_sum_le (pieces i) (f i)
      refine (pow_le_pow_left₀ (norm_nonneg _) h 2).trans ?_
      refine (sq_sum_le_card_mul_sum_sq (s := pieces i) (f := fun j => ‖f i j‖)).trans ?_
      exact mul_le_mul (by exact_mod_cast hm i hi)
        (sum_le_sum_of_subset_of_nonneg (hs i hi) fun _ _ _ => sq_nonneg _)
        (by positivity) (by positivity)
    _ ≤ _ := by
      rw [← mul_sum, sum_comm]
      exact mul_le_mul_of_nonneg_left (sum_le_sum he) (by positivity)

/-- Nonnegative masses b can be combined before squaring. -/
theorem increment_mass {ι : Type*} (S : Finset ι) (a : ι → ℂ) (b : ι → ℝ)
    (h : ∀ i ∈ S, ‖a i‖ ≤ b i) :
    ∑ i ∈ S, ‖a i‖^2 ≤ (∑ i ∈ S, b i)^2 := by
  have hb : ∀ i ∈ S, 0 ≤ b i := fun i hi => (norm_nonneg _).trans (h i hi)
  conv_rhs => rw [sq, sum_mul]
  refine sum_le_sum fun i hi => ?_
  rw [sq]
  exact mul_le_mul (h i hi) ((h i hi).trans (single_le_sum hb hi))
    (norm_nonneg _) (hb i hi)

/-- Exponents for the supremum, the second moment and the exceptional set. -/
theorem moving_cutoffs_budget {p d : ℝ} (hp : p ≤ 2/3) (hd : d ≤ 1/16) :
    let k := max (p+d) (2/3)
    k ≤ 35/48 ∧ 1+2*k ≤ 59/24 ∧ 1+2*k-2 ≤ 11/24 := by
  have h : max (p+d) (2/3) ≤ 35/48 := max_le (by linarith) (by norm_num)
  dsimp
  exact ⟨h, by linarith, by linarith⟩

end B33

#print axioms B33.row_interval
#print axioms B33.telescope_squares
#print axioms B33.selected_bessel
#print axioms B33.increment_mass
#print axioms B33.moving_cutoffs_budget
