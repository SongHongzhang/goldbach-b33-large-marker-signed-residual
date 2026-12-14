import Mathlib

namespace B33

theorem centered_density (j x w : ℝ) :
    1/(j*x*w) - (1/(j*x))/w - (1/(j*w))/x + (1/j)/(x*w) = 0 := by
  simp only [div_eq_mul_inv, mul_inv_rev]
  ring

theorem moving_determinant (z w t u r s h h' Z Z' k k' b b' : ℤ)
    (ha : u*Z = k + w*t*b) (hb : s*Z' = k' + w*r*b') :
    z*(h*r*Z - h'*t*Z')*(u*s) ≡ z*(h*k*r*s - h'*k'*t*u) [ZMOD w] := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨z*t*r*(h'*u*b' - h*s*b), ?_⟩
  linear_combination -z*h*r*s * ha + z*h'*t*u * hb

/-- The second factor in the denominator differs from the first by
    a multiple of the difference parameter. -/
theorem gap_gcd (k t u : ℕ) (h : u ≡ t [MOD k]) :
    Nat.gcd k (t*u) = Nat.gcd k (t^2) := by
  rw [sq]
  have h' := h.mul_left t
  rw [Nat.gcd_rec k (t*u), Nat.gcd_rec k (t*t)]
  exact congrArg (fun r => Nat.gcd r k) h'

theorem fixed_budget {q j t z : ℝ}
    (hq : q ≤ 438/1000) (hj : j ≤ 1/16)
    (ht : t ≤ 113/1000) (hl : 8/100 ≤ t) (hz : 9999/10000 ≤ z) :
    let h := 2*q + j - z + t
    j-t ≤ -175/10000 ∧ h - (t-j) - t ≤ -789/10000 ∧
    2*h + t - q/2 ≤ -28/10000 ∧ 2*h - q ≤ -33/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem five_or_less {x : ℝ} (h : x ≤ 2/3) : x < 6*(113/1000) := by
  linarith

end B33

#print axioms B33.centered_density
#print axioms B33.moving_determinant
#print axioms B33.gap_gcd
#print axioms B33.fixed_budget
#print axioms B33.five_or_less
