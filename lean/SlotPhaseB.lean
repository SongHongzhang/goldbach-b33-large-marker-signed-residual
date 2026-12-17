import Mathlib

namespace B33

theorem bslotphase_shift (x y a b d r : ℝ) :
    r*(x + (a+d)-(b+d)) + y - ((a+d)-(b+d)) = r*x + y + (r-1)*(a-b) := by ring

theorem bslotphase_unit {ι : Type} [Fintype ι] (v u : ι → ℂ)
    (h : ∀ k, ‖u k‖ = 1) :
    ∑ k, ‖u k * v k‖^2 = ∑ k, ‖v k‖^2 := by
  simp only [norm_mul, h, one_mul]

theorem bslotphase_count {G : Type} [AddCommGroup G] [Fintype G] [DecidableEq G]
    (a b v : G) :
    ∑ u : G, (if a+u=b+v then (1:ℝ) else 0) = 1 := by
  simp_rw [show ∀ u, a+u=b+v ↔ u=b+v-a from fun u => by rw [add_comm a, eq_sub_iff_add_eq]]
  simp

theorem bslotphase_surplus (X E Y α δ : ℝ) (h : α*Y ≤ X) (g : |X-E| ≤ δ) :
    α*Y-δ ≤ E := by linarith [(abs_le.mp g).2]

theorem bslotphase_mean (s t y e δ : ℝ) (h : s ≤ t)
    (g : t = y+e) (k : |e| ≤ δ) : s ≤ y+δ := by linarith [(abs_le.mp k).2]

end B33

#print axioms B33.bslotphase_shift
#print axioms B33.bslotphase_unit
#print axioms B33.bslotphase_count
#print axioms B33.bslotphase_surplus
#print axioms B33.bslotphase_mean
