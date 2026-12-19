import Mathlib

namespace B33

theorem bfibwin_direction {R : Type} [CommRing R] (a b c d : R) :
    a*b-c*d = (a-c)*b+(b-d)*c := by ring

theorem bfibwin_lattice (v d q : ℝ) (hv : 0 < v) (hd : v ≤ d) (hq : 0 < q) :
    v^2*(d/v)*(1+v*d/q)*(1+d/v) ≤ 2*d^2*(1+d^2/q) := by
  have h0 : 0 < d := lt_of_lt_of_le hv hd
  have h1 : v*d/q ≤ d^2/q := by
    rw [sq]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hd h0.le) hq.le
  have h2 : d*(v+d) ≤ 2*d^2 := by nlinarith
  rw [show v^2*(d/v)*(1+v*d/q)*(1+d/v) = d*(v+d)*(1+v*d/q) by field_simp]
  exact mul_le_mul h2 (by linarith) (by positivity) (by positivity)

theorem bfibwin_dual (q d n : ℝ) (hq : 0 < q) (hn : 0 < n)
    (h : q ≤ d^2) (ht : q ≤ d*n) :
    (q/n)^4*(q*n^2+n^4)/q^2 ≤ 2*q*d^2 := by
  have h1 : q^2 ≤ (d*n)^2 := pow_le_pow_left₀ hq.le ht 2
  rw [mul_pow] at h1
  rw [show (q/n)^4*(q*n^2+n^4)/q^2 = q*(q^2/n^2+q) by field_simp]
  have h2 := (div_le_iff₀ (sq_pos_of_pos hn)).mpr h1
  nlinarith

theorem bfibwin_resonance {G : Type} [CommGroup G] (a b c : G)
    (h : a*b^2 = 1) (k : a*c^2 = 1) : (b/c)^2 = 1 := by
  rw [div_pow, mul_left_cancel (h.trans k.symm), div_self' _]

theorem bfibwin_mass {ι : Type} (s : Finset ι) (r v : ι → ℝ) (b : ℝ)
    (h : ∀ i ∈ s, r i ^ 2 ≤ b^2*v i) :
    ∑ i ∈ s, r i ^ 2 ≤ b^2 * ∑ i ∈ s, v i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum h

end B33

#print axioms B33.bfibwin_direction
#print axioms B33.bfibwin_lattice
#print axioms B33.bfibwin_dual
#print axioms B33.bfibwin_resonance
#print axioms B33.bfibwin_mass
