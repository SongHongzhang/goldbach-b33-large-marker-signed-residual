import Mathlib

namespace B33

theorem brafold_edge {ι : Type*} (s : Finset ι) (x y : ι → ℝ) :
    (∑ i ∈ s, x i * y i)^2 ≤ (∑ i ∈ s, (x i)^2) * ∑ i ∈ s, (y i)^2 :=
  Finset.sum_mul_sq_le_sq_mul_sq s x y

theorem brafold_rect {ι κ τ : Type*} (s : Finset ι) (t : Finset κ) (u : Finset τ)
    (x : ι → τ → ℝ) (y : κ → τ → ℝ) :
    (∑ i ∈ s, ∑ j ∈ t, (∑ w ∈ u, x i w * y j w)^2) ≤
    (∑ i ∈ s, ∑ w ∈ u, (x i w)^2) * ∑ j ∈ t, ∑ w ∈ u, (y j w)^2 := by
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun j _ => brafold_edge u (x i) (y j)

theorem brafold_four {ι κ σ τ π ω : Type*}
    (s : Finset ι) (t : Finset κ) (u : Finset σ) (v : Finset τ)
    (p : Finset π) (w : Finset ω)
    (A : ι → κ → π → ℝ) (B : σ → τ → π → ℝ)
    (C : ι → σ → ω → ℝ) (D : κ → τ → ω → ℝ) :
    let X := fun i j k l => ∑ a ∈ p, A i j a * B k l a
    let Y := fun i j k l => ∑ b ∈ w, C i k b * D j l b
    (∑ i ∈ s, ∑ j ∈ t, ∑ k ∈ u, ∑ l ∈ v, X i j k l * Y i j k l)^2 ≤
      ((∑ i ∈ s, ∑ j ∈ t, ∑ a ∈ p, (A i j a)^2) *
       (∑ k ∈ u, ∑ l ∈ v, ∑ a ∈ p, (B k l a)^2)) *
      ((∑ i ∈ s, ∑ k ∈ u, ∑ b ∈ w, (C i k b)^2) *
       (∑ j ∈ t, ∑ l ∈ v, ∑ b ∈ w, (D j l b)^2)) := by
  intro X Y
  have h := brafold_edge ((s ×ˢ t) ×ˢ (u ×ˢ v))
    (fun z => X z.1.1 z.1.2 z.2.1 z.2.2) (fun z => Y z.1.1 z.1.2 z.2.1 z.2.2)
  simp only [Finset.sum_product] at h
  refine h.trans (mul_le_mul ?_ ?_ (by positivity) (by positivity))
  · have h1 := brafold_rect (s ×ˢ t) (u ×ˢ v) p
      (fun z => A z.1 z.2) (fun z => B z.1 z.2)
    simpa only [Finset.sum_product] using h1
  · have h2 := brafold_rect (s ×ˢ u) (t ×ˢ v) w
      (fun z => C z.1 z.2) (fun z => D z.1 z.2)
    simp only [Finset.sum_product] at h2
    refine le_trans (le_of_eq ?_) h2
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm

theorem brafold_range (l : ℝ) (h : l ≤ 11) :
    (58/10 + 4*l)/2 ≤ 249/10 ∧
    (441/10 + 57/10)/2 = (249/10 : ℝ) ∧
    2*(249/10 : ℝ) = 498/10 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.brafold_edge
#print axioms B33.brafold_rect
#print axioms B33.brafold_four
#print axioms B33.brafold_range
