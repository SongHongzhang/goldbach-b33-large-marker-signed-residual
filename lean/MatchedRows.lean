import Mathlib

namespace B33
open Finset
noncomputable section
variable {ι κ : Type*} [DecidableEq ι]

def pairDelta (u v a : ι) : ℝ :=
  (if a = u then 1 else 0) - (if a = v then 1 else 0)

def change (K : Finset κ) (w : κ → ℝ) (u v : κ → ι × ι) (a b : ι) : ℝ :=
  ∑ k ∈ K, -w k * pairDelta (u k).1 (u k).2 a * pairDelta (v k).1 (v k).2 b

theorem test_delta (S : Finset ι) (f : ι → ℝ) (u v : ι) (hu : u ∈ S) (hv : v ∈ S) :
    ∑ a ∈ S, f a * pairDelta u v a = f u - f v := by
  simp [pairDelta, mul_sub, sum_sub_distrib, hu, hv]

theorem row_change (S : Finset ι) (K : Finset κ) (w : κ → ℝ)
    (u v : κ → ι × ι) (hv : ∀ k ∈ K, (v k).1 ∈ S ∧ (v k).2 ∈ S) (a : ι) :
    ∑ b ∈ S, change K w u v a b = 0 := by
  unfold change
  rw [sum_comm]
  refine sum_eq_zero fun k hk => ?_
  have h := hv k hk
  exact (test_delta S (fun _ => -w k * pairDelta (u k).1 (u k).2 a) _ _ h.1 h.2).trans
    (sub_self _)

theorem change_test (S : Finset ι) (K : Finset κ) (w : κ → ℝ)
    (u v : κ → ι × ι) (hu : ∀ k ∈ K, (u k).1 ∈ S ∧ (u k).2 ∈ S)
    (hv : ∀ k ∈ K, (v k).1 ∈ S ∧ (v k).2 ∈ S) (f g : ι → ℝ) :
    (∑ a ∈ S, ∑ b ∈ S, f a * g b * change K w u v a b) =
      ∑ k ∈ K, -w k * (f (u k).1 - f (u k).2) * (g (v k).1 - g (v k).2) := by
  simp only [change, mul_sum]
  simp only [sum_comm (s := S) (t := K)]
  apply sum_congr rfl
  intro k hk
  rw [← test_delta S f _ _ (hu k hk).1 (hu k hk).2,
    ← test_delta S g _ _ (hv k hk).1 (hv k hk).2, mul_assoc, sum_mul_sum, mul_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [mul_sum]
  exact sum_congr rfl fun b _ => by ring

theorem signed_change (S : Finset ι) (K : Finset κ) (w : κ → ℝ)
    (u v : κ → ι × ι) (hu : ∀ k ∈ K, (u k).1 ∈ S ∧ (u k).2 ∈ S)
    (hv : ∀ k ∈ K, (v k).1 ∈ S ∧ (v k).2 ∈ S) (f : ι → ℝ)
    (hf : ∀ k ∈ K, f (u k).1 = 1 ∧ f (u k).2 = -1 ∧ f (v k).1 = 1 ∧ f (v k).2 = -1) :
    (∑ a ∈ S, ∑ b ∈ S, f a * f b * change K w u v a b) = -4 * ∑ k ∈ K, w k := by
  rw [change_test S K w u v hu hv, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hf k hk
  rw [h₁,h₂,h₃,h₄]
  ring

end
end B33

#print axioms B33.test_delta
#print axioms B33.row_change
#print axioms B33.change_test
#print axioms B33.signed_change
