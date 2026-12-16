import Mathlib

namespace B33

theorem slope_switch {x c z : ℝ} (hx : 0.0619 ≤ x) (hu : x ≤ 0.0621)
    (hc : 6*c = 0.61734-4*x) :
    let d := 3/2*(1/16-c)
    0.0013 < d ∧ d < 0.001915 ∧
    (c-z/3 < 1/16-z ↔ z < d) ∧
    (z ≤ d → 0.060585 < c-z/3) := by
  dsimp
  refine ⟨?_,?_,⟨?_,?_⟩,?_⟩ <;> intros <;> linarith

theorem slope_sign {x c : ℝ} (hx : 0.0619 ≤ x) (hu : x ≤ 0.0621)
    (hc : 6*c = 0.61734-4*x) :
    10 < 16-1/(3*c) ∧ 16-1/(3*c) < 11 := by
  have h : 0 < 3*c := by linarith
  constructor
  · rw [lt_sub_comm, div_lt_iff₀ h]
    linarith
  · rw [sub_lt_comm, lt_div_iff₀ h]
    linarith

theorem slope_derivative {c : ℝ} (hc : 0 < c) :
    HasDerivAt (fun z : ℝ => Real.log (1/16-z) - Real.log (c-z/3))
      (-(16-1/(3*c))) 0 := by
  have hi := hasDerivAt_id' (0 : ℝ)
  have ha := (hi.const_sub (1/16 : ℝ)).log (by norm_num)
  have hb := ((hi.div_const 3).const_sub c).log (by simpa using hc.ne')
  convert ha.sub hb using 1
  field_simp
  ring

theorem boundary_local {p : ℝ} (hp : 2 < p) :
    (1-1/(p-1))/(1-1/p) = 1-1/(p-1)^2 ∧ 0 < 1-1/(p-1)^2 := by
  have h : 0 < p-1 := by linarith
  have h' : 0 < p := by linarith
  constructor
  · field_simp
    ring
  · rw [sub_pos, div_lt_iff₀ (by positivity : 0 < (p-1)^2)]
    nlinarith

theorem boundary_primes {p w s : ℝ} (hu : p ≤ 0.61)
    (hw : 0.0619 ≤ w) (hx : w ≤ 0.0621)
    (hs : 0.002 ≤ s) (hy : s ≤ 0.003) :
    0.28 < 1-p-w-s ∧ 1/3 < 1-p ∧ 1/16 < s+w ∧ s+w < 0.0827 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

#print axioms slope_switch
#print axioms slope_sign
#print axioms slope_derivative
#print axioms boundary_local
#print axioms boundary_primes
end B33
