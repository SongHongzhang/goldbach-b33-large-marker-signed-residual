import Mathlib

namespace B33

theorem bmelslice_separate {G : Type} [CommMonoid G] (χ : G →* ℂ) (h w : G) :
    χ (h^2*w) = χ h ^ 2 * χ w := by
  rw [map_mul, map_pow]

theorem bmelslice_swap {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (A : ι → ℂ) (D : ι → ℂ) (B : ι → κ → ℂ) (X : κ → ℂ) :
    ∑ i ∈ s, ∑ j ∈ t, (D i * X j)*(A i * B i j) =
    ∑ i ∈ s, A i * (D i * ∑ j ∈ t, B i j * X j) := by
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  refine Finset.sum_congr rfl ?_
  intros
  ring

theorem bmelslice_gram (s v m x k : ℝ) (_hm : 0 ≤ m)
    (h : s^2 ≤ m^2*v) (g : v ≤ m*x*k^2) :
    s^2 ≤ m^3*x*k^2 := by
  calc
    s^2 ≤ m^2*(m*x*k^2) := h.trans (mul_le_mul_of_nonneg_left g (sq_nonneg _))
    _ = _ := by ring

theorem bmelslice_norm (h k l m : ℝ) (a : h ≠ 0) (b : k ≠ 0) (c : l ≠ 0) :
    k / (h*k^2*l^2)^2 * (l^4*m*h^2*k^2) = m/k := by
  field_simp

theorem bmelslice_window (s x y z a c g : ℝ)
    (hx : 84.99999 ≤ x) (_hu : x ≤ 85.00001)
    (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    p-k < -12.98 ∧ p+12-k < -0.98 ∧ p+3*15.5/4+x/4-3*k/2 < -0.11 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bmelslice_separate
#print axioms B33.bmelslice_swap
#print axioms B33.bmelslice_gram
#print axioms B33.bmelslice_norm
#print axioms B33.bmelslice_window
